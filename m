From: "Benjamin Esham" <benjamin@esham.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] weechat: add a mkWeechatScript function
Date: Sat, 17 Aug 2019 19:12:58 +0000
Message-ID: <66786.patch.317291196d36@nixpkgs.nixlore.dev>
In-Reply-To: <66786@nixpkgs.nixlore.dev>
References: <66786@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/66786/commits/317291196d3692ee628dad9a0258b265f505e52b
X-GitHub-Login: bdesham
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../irc/weechat/scripts/mk-weechat-script.nix | 53 +++++++++++++++++++
 1 file changed, 53 insertions(+)
 create mode 100644 pkgs/applications/networking/irc/weechat/scripts/mk-weechat-script.nix

diff --git a/pkgs/applications/networking/irc/weechat/scripts/mk-weechat-script.nix b/pkgs/applications/networking/irc/weechat/scripts/mk-weechat-script.nix
new file mode 100644
index 000000000000..4f9147102dd7
--- /dev/null
+++ b/pkgs/applications/networking/irc/weechat/scripts/mk-weechat-script.nix
@@ -0,0 +1,53 @@
+{ stdenv, fetchFromGitHub }:
+
+# This is a variant of mkDerivation to make derivations for the scripts on the
+# Weechat Scripts site (https://weechat.org/scripts/). These scripts are stored
+# in a Git repository at https://github.com/weechat/scripts. To build a script,
+# this function downloads a particular revision of that repository and extracts
+# a particular file. (All of the scripts on that site are interpreted, so no
+# build phase is needed.)
+
+# The name of the derivation to be produced.
+{ pname
+# The version of the derivation.
+, version
+# The filename (including extension) of the script.
+, filename
+# The subfolder within the Git repo in which this script can be found. This
+# value can be inferred from the value of "filename"; it shouldn't be necessary
+# to set it explicitly.
+, subfolder ? if stdenv.lib.strings.hasSuffix ".scm" filename then "guile"
+         else if stdenv.lib.strings.hasSuffix ".js"  filename then "javascript"
+         else if stdenv.lib.strings.hasSuffix ".lua" filename then "lua"
+         else if stdenv.lib.strings.hasSuffix ".pl"  filename then "perl"
+         else if stdenv.lib.strings.hasSuffix ".py"  filename then "python"
+         else if stdenv.lib.strings.hasSuffix ".tcl" filename then "tcl"
+         else throw "The value of the \"filename\" attribute has an unrecognized suffix"
+# The revision of the scripts repo.
+, repoRev
+# The checksum of this revision of the repo.
+, repoSha256
+# The usual derivation metadata (description, license, etc.).
+, meta
+} @ attrs:
+
+stdenv.mkDerivation rec {
+  inherit (pname version meta);
+
+  name = "${pname}-${version}";
+
+  src = fetchFromGitHub {
+    owner = "weechat";
+    repo = "scripts";
+    rev = repoRev;
+    sha256 = repoSha256;
+  };
+
+  passthru.scripts = [ filename ];
+
+  dontBuild = true;
+
+  installPhase = ''
+    install -D -m 0644 ${subfolder}/${filename} $out/share/${filename}
+  '';
+}
