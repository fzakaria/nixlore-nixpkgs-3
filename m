From: "Aaron Andersen" <aaron@fosslib.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 10/18] some cleanup of the package .nix file as recommended by @jtojnar
Date: Sun, 26 Aug 2018 01:14:38 +0000
Message-ID: <45638.patch.bd50320cb1fe@nixpkgs.nixlore.dev>
In-Reply-To: <45638@nixpkgs.nixlore.dev>
References: <45638@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45638/commits/bd50320cb1fe6e16294d93d7d051ecd4111e3a16
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/system/incron/default.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/tools/system/incron/default.nix b/pkgs/tools/system/incron/default.nix
index 4133342f6c4d..43b91f6fac1b 100644
--- a/pkgs/tools/system/incron/default.nix
+++ b/pkgs/tools/system/incron/default.nix
@@ -16,15 +16,15 @@ stdenv.mkDerivation rec {
     sed -i "s|/bin/bash|${bash}/bin/bash|g" usertable.cpp
   '';
 
-  installPhase = ''
+  installFlags = [ "PREFIX=$(out)" ];
+  installTargets = [ "install-man" ];
+
+  preInstall = ''
     mkdir -p $out/bin
 
     # make install doesn't work because setuid and permissions
     # just manually install the binaries instead
     cp incrond incrontab $out/bin/
-
-    # make install-man is fine for documentation
-    make install-man
   '';
 
   meta = with stdenv.lib; {
