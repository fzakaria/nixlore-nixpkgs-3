From: "Matthias Beyer" <mail@beyermatthias.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] taskserver: Install phase: Export pki generator script
Date: Tue, 06 Oct 2015 11:34:46 +0000
Message-ID: <10251.patch.c1189aa47ad3@nixpkgs.nixlore.dev>
In-Reply-To: <10251@nixpkgs.nixlore.dev>
References: <10251@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/10251/commits/c1189aa47ad37f2823523b8b6eaefdefbc636965
X-GitHub-Login: matthiasbeyer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The generator script needs "certtool" in the PATH, so we export gnutls
(which provides the "certtool")

The scripts live in $out/bin/pki now and the relative pathes inside them
are patched to be absolute pathes.
---
 pkgs/servers/misc/taskserver/default.nix | 18 +++++++++++++++++-
 1 file changed, 17 insertions(+), 1 deletion(-)

diff --git a/pkgs/servers/misc/taskserver/default.nix b/pkgs/servers/misc/taskserver/default.nix
index 3d34bb8e11f2..71318a3570d9 100644
--- a/pkgs/servers/misc/taskserver/default.nix
+++ b/pkgs/servers/misc/taskserver/default.nix
@@ -11,7 +11,23 @@ stdenv.mkDerivation rec {
     sha256 = "1d110q9vw8g5syzihxymik7hd27z1592wkpz55kya6lphzk8i13v";
   };
 
-  nativeBuildInputs = [ cmake libuuid gnutls ];
+  nativeBuildInputs = [ cmake libuuid ];
+
+  propagatedBuildInputs = [ gnutls ];
+
+  installPhase = ''
+    mkdir -p $out/bin
+    mkdir -p $out/bin/pki
+    mkdir -p $out/share
+
+    cp ../src/taskdctl src/taskd $out/bin/
+    cp ../pki/{generate{,.{ca,client,crl,server}},vars} $out/bin/pki/
+  '';
+
+  postFixup = ''
+    sed -i "s,^\./,$out/bin/pki/," $out/bin/pki/generate
+    sed -i "s,\./vars,$out/bin/pki/vars," $out/bin/pki/generate*
+  '';
 
   meta = {
     description = "Server for synchronising Taskwarrior clients";
