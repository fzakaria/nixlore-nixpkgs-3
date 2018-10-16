From: "Graham Christensen" <graham@grahamc.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/9] nixpkgs docs: add doc tests
Date: Tue, 16 Oct 2018 01:55:28 +0000
Message-ID: <48497.patch.d035cda270fa@nixpkgs.nixlore.dev>
In-Reply-To: <48497@nixpkgs.nixlore.dev>
References: <48497@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48497/commits/d035cda270fa40eb407ac05a98ec3f61a2e3b21d
X-GitHub-Login: grahamc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Also, hide <programlisting role="context"> which are for doc-tests.
---
 doc/Makefile                         |   4 +
 doc/_build/customisations-common.xsl |   8 ++
 doc/default.nix                      |   8 +-
 doc/functions/library/test.py        | 165 +++++++++++++++++++++++++++
 4 files changed, 184 insertions(+), 1 deletion(-)
 create mode 100755 doc/functions/library/test.py

diff --git a/doc/Makefile b/doc/Makefile
index f9accc27c62e..18870eed3bf2 100644
--- a/doc/Makefile
+++ b/doc/Makefile
@@ -23,6 +23,10 @@ clean:
 	rm -rf ./out/ ./highlightjs
 	rm _build/xsl
 
+.PHONY: doc-tests
+doc-tests:
+	./functions/library/test.py
+
 .PHONY: validate
 validate: manual-full.xml
 	jing "$$RNG" manual-full.xml
diff --git a/doc/_build/customisations-common.xsl b/doc/_build/customisations-common.xsl
index 34a2574d9f02..e5813ecfda0d 100644
--- a/doc/_build/customisations-common.xsl
+++ b/doc/_build/customisations-common.xsl
@@ -11,6 +11,7 @@ what feels like extra quotes.
 -->
 <xsl:stylesheet
     xmlns:xsl="http://www.w3.org/1999/XSL/Transform"
+    xmlns:docbook="http://docbook.org/ns/docbook"
     version="1.0">
 
   <xsl:param name="admon.graphics" select="1"/>
@@ -22,4 +23,11 @@ what feels like extra quotes.
   <xsl:param name="html.script" select="'./highlightjs/highlight.pack.js ./highlightjs/loader.js'"/>
   <xsl:param name="admon.style" select="''" />
   <xsl:param name="callout.graphics.extension" select="'.svg'" />
+
+  <xsl:template match="docbook:programlisting[@role='context']">
+    <!--
+        Delete "context" programlistings, which provide execution
+        context to the doc-test tests.
+    -->
+  </xsl:template>
 </xsl:stylesheet>
diff --git a/doc/default.nix b/doc/default.nix
index 3d8baeeefbe4..6a60bf473698 100644
--- a/doc/default.nix
+++ b/doc/default.nix
@@ -6,7 +6,8 @@ in
 pkgs.stdenv.mkDerivation {
   name = "nixpkgs-manual";
 
-  buildInputs = with pkgs; [ pandoc libxml2 libxslt zip jing  xmlformat ];
+  buildInputs = with pkgs; [ pandoc libxml2 libxslt zip jing xmlformat
+    python3 nix ];
 
   src = ./.;
 
@@ -25,6 +26,11 @@ pkgs.stdenv.mkDerivation {
     echo ${lib.version} > .version
   '';
 
+  doCheck = true;
+  checkPhase = ''
+    NIX_STATE_DIR=/tmp/var python3 ./functions/library/test.py --lib-dir ${../lib}
+  '';
+
   installPhase = ''
     dest="$out/share/doc/nixpkgs"
     mkdir -p "$(dirname "$dest")"
diff --git a/doc/functions/library/test.py b/doc/functions/library/test.py
new file mode 100755
index 000000000000..ba0c9bc3355a
--- /dev/null
+++ b/doc/functions/library/test.py
@@ -0,0 +1,165 @@
+#!/usr/bin/env python3
+
+from pprint import pprint
+import xml.etree.ElementTree as ET
+import subprocess
+import json
+import os
+import glob
+import itertools
+import sys
+import shlex
+import argparse
+
+def debug(msg):
+    print(msg, file=sys.stderr)
+
+def indent(string, by):
+    return "\n".join(["{}{}".format(by, line) for line in string.split("\n")])
+
+def find_examples(tree):
+    ns = {
+        'docbook': 'http://docbook.org/ns/docbook',
+    }
+
+    for example in tree.findall('.//docbook:example', ns):
+        xml_id = example.attrib['{http://www.w3.org/XML/1998/namespace}id']
+
+        title = example.find('docbook:title', ns)
+        if xml_id is None and title is None:
+            debug('Skipping <example> with no <title> or xml:id')
+            continue
+        elif xml_id is None:
+            debug('Skipping <example> with title "{}" because it has no xml:id'.format(title.text))
+            continue
+
+        code = example.find('.//docbook:programlisting[@role="input"]', ns)
+        if code is None:
+            debug('Skipping example {}: no <programlisting role="input">'.format(xml_id))
+            continue
+
+        expect = example.find('.//docbook:programlisting[@role="output"]', ns)
+        if expect is None:
+            debug('Skipping example {}: no <programlisting role="output">'.format(xml_id))
+            continue
+
+        context = example.find('.//docbook:programlisting[@role="context"]', ns)
+        if context is None:
+            context = '{}'
+        else:
+            context = context.text
+
+        yield {
+            "id": xml_id,
+            "context": context,
+            "code": code.text,
+            "expect": expect.text,
+        }
+
+def print_success(example):
+    print("{}: pass".format(example['id']))
+
+def print_failure(example, full_expression, result):
+    print("--------  Doc test failure  --------")
+    print("ID: {}".format(example['id']))
+    print("Executing:")
+    print("")
+    print(full_expression)
+    print("")
+    print("Expecting:")
+    print(indent(example['expect'], "  "))
+    print("Found:")
+    print(indent(result['actual'], "  "))
+    print("----")
+
+def print_execution_failure(example, full_expression, exception):
+    print("--------  Doc test execution failure  --------")
+    print("ID: {}".format(example['id']))
+    print("Evaluating the Nix expression:")
+    print("")
+    print(full_expression)
+    print("")
+    print("with the following command failed with exit code {}:".format(exception.returncode))
+    print("")
+    print(indent(" ".join([shlex.quote(part) for part in exception.cmd]), "    "))
+    print("")
+    print("and the command printed:")
+    print(indent(exception.output.decode("utf-8"), "  "))
+
+def main():
+    parser = argparse.ArgumentParser(description='Execute doc tests for the Nixpkgs manual..')
+    default_lib_dir = os.path.realpath(os.path.dirname(os.path.dirname(os.path.realpath(__file__)) + "/../../../lib/"))
+    parser.add_argument('--lib-dir', dest='library_dir', type=os.path.realpath,
+                        default=default_lib_dir,
+                        help='Source of the library to test against (default: {})'.format(default_lib_dir))
+    parser.add_argument('ids', metavar='id', type=str, nargs='*',
+                        help='an example ID to test')
+
+    args = parser.parse_args()
+
+    doc_root = os.path.dirname(os.path.realpath(__file__))
+    all_doc_files = glob.glob("{}/*.xml".format(doc_root))
+
+    all_docs = (ET.parse(filename) for filename in all_doc_files)
+    all_examples = itertools.chain(*(find_examples(doc) for doc in all_docs))
+
+    if args.ids:
+        checklist = args.ids
+        filtered_examples = itertools.filterfalse(
+            (lambda ex: ex['id'] not in checklist),
+            all_examples
+        )
+    else:
+        filtered_examples = all_examples
+
+    passed = 0
+    failed = []
+
+    for example in filtered_examples:
+        full_expression = """
+          {{
+            actual = let
+                lib = import {};
+                context = ({}
+                );
+              in with context; ({}
+              );
+            expect = (\n{}
+            );
+          }}
+        """.format(args.library_dir,
+                   indent(example['context'], "                  "),
+                   indent(example['code'], "                  "),
+                   indent(example['expect'], "              "))
+
+        try:
+            results = subprocess.check_output(["nix-instantiate", "--eval", "--json",
+                                    "--strict", "-E", full_expression],
+                                    stderr=subprocess.STDOUT
+                                    )
+        except subprocess.CalledProcessError as e:
+            print_execution_failure(example, full_expression, e)
+            failed.append(example['id'])
+            continue
+
+        parsed = json.loads(results)
+
+        if parsed['expect'] == parsed['actual']:
+            passed += 1
+            print_success(example)
+        else:
+            print_failure(example, full_expression, parsed)
+            failed.append(example['id'])
+
+    print("{} passed, {} failed".format(passed, len(failed)))
+
+    if failed != []:
+        print("Retry failing examples with:")
+        print("{} --lib-dir {} {}".format(
+            __file__,
+            shlex.quote(args.library_dir),
+            " ".join([shlex.quote(id) for id in failed])))
+        exit(1)
+
+if __name__ == "__main__":
+    main()
