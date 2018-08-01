From: =?utf-8?q?L=C3=A9o_Gaspard?= <leo@gaspard.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/6] fixup: add links to upstream issues
Date: Wed, 01 Aug 2018 04:55:53 +0000
Message-ID: <44288.patch.6195eee47a11@nixpkgs.nixlore.dev>
In-Reply-To: <44288@nixpkgs.nixlore.dev>
References: <44288@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44288/commits/6195eee47a11fbc73e655e619cc3162af245c25e
X-GitHub-Login: Ekleog
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/tools/global-platform-pro/default.nix | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/tools/global-platform-pro/default.nix b/pkgs/development/tools/global-platform-pro/default.nix
index 8bdb14c7c657..7c697bc5e576 100644
--- a/pkgs/development/tools/global-platform-pro/default.nix
+++ b/pkgs/development/tools/global-platform-pro/default.nix
@@ -3,7 +3,7 @@
 # TODO: This is quite a bit of duplicated logic with gephi. Factor it out?
 stdenv.mkDerivation rec {
   pname = "global-platform-pro";
-  version = "0.3.10-rc11";
+  version = "0.3.10-rc11"; # Waiting for release https://github.com/martinpaljak/GlobalPlatformPro/issues/128
   describeVersion = "v0.3.10-rc11-0-g8923747"; # git describe --tags --always --long --dirty
   name = "${pname}-${version}";
 
@@ -18,6 +18,8 @@ stdenv.mkDerivation rec {
   # run. As `fetchFromGitHub` doesn't fetch a full-fledged git repository,
   # this command can only fail at build-time. As a consequence, we include the
   # `describeVersion` variable defined above here.
+  #
+  # See upstream issue https://github.com/martinpaljak/GlobalPlatformPro/issues/129
   patches = [ (writeText "${name}-version.patch" ''
     diff --git a/pom.xml b/pom.xml
     index 1e5a82d..1aa01fe 100644
