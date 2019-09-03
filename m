From: "Graham Christensen" <graham@grahamc.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 74/81] nix-doc-tools: build man pages
Date: Tue, 03 Sep 2019 17:43:01 +0000
Message-ID: <68020.patch.202d2e556da3@nixpkgs.nixlore.dev>
In-Reply-To: <68020@nixpkgs.nixlore.dev>
References: <68020@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/68020/commits/202d2e556da37728c528ed1656d5c04f6700a7c8
X-GitHub-Login: grahamc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/misc/nix-doc-tools/default.nix | 11 +++++++++++
 1 file changed, 11 insertions(+)

diff --git a/pkgs/tools/misc/nix-doc-tools/default.nix b/pkgs/tools/misc/nix-doc-tools/default.nix
index 2b8e2c7fd267..0cfde816785b 100644
--- a/pkgs/tools/misc/nix-doc-tools/default.nix
+++ b/pkgs/tools/misc/nix-doc-tools/default.nix
@@ -129,6 +129,17 @@ let
       --noxincludenode "$input" \
       --output "${combined-file-name}"
 
+    # Build the man pages
+    mkdir -p $output/share/man
+    xsltproc --nonet \
+      --maxdepth 6000 \
+      --param man.output.in.separate.dir 1 \
+      --param man.output.base.dir "'$output/share/man/'" \
+      --param man.endnotes.are.numbered 0 \
+      --param man.break.after.slash 1 \
+      ${docbook-xsl-ns}/xml/xsl/docbook/manpages/docbook.xsl \
+      ${combined-file-name}
+
     # Build the HTML docs
     mkdir -p "$output/share/doc/${name}/html"
     cp -r ./generated/web/* "$output/share/doc/${name}/html"
