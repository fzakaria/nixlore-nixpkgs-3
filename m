From: =?utf-8?q?J=C3=B6rg_Thalheim?= <joerg@thalheim.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/6] pythonPackage.cmd2: add vanity dependencies
Date: Mon, 19 Feb 2018 02:09:55 +0000
Message-ID: <35162.patch.e5017fd6fe06@nixpkgs.nixlore.dev>
In-Reply-To: <35162@nixpkgs.nixlore.dev>
References: <35162@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35162/commits/e5017fd6fe06a1a0258e9f72bcc07f82997eb4a5
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/cmd2/default.nix | 9 +++++++++
 1 file changed, 9 insertions(+)

diff --git a/pkgs/development/python-modules/cmd2/default.nix b/pkgs/development/python-modules/cmd2/default.nix
index 1c1390c2f042..40e5c4be3e35 100644
--- a/pkgs/development/python-modules/cmd2/default.nix
+++ b/pkgs/development/python-modules/cmd2/default.nix
@@ -16,6 +16,15 @@ buildPythonPackage rec {
 
   LC_ALL="en_US.UTF-8";
 
+  postPatch = stdenv.isDarwin ''
+    # Fake the impure dependencies pbpaste and pbcopy
+    mkdir bin
+    echo '#/bin/sh' > bin/pbpaste
+    echo '#/bin/sh' > bin/pbcopy
+    chmod +x bin/{pbpaste,bpcopy}
+    export PATH=$(realpath bin):$PATH
+  '';
+
   checkInputs= [ pytest mock which vim glibcLocales ];
   checkPhase = ''
     # test_path_completion_user_expansion might be fixed in the next release
