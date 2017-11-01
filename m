From: "midchildan" <midchildan+git@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] mikutter: prevent gems from locally-installed plugins from being included as a dependency
Date: Wed, 01 Nov 2017 06:56:02 +0000
Message-ID: <31074.patch.3dd5d52b72f2@nixpkgs.nixlore.dev>
In-Reply-To: <31074@nixpkgs.nixlore.dev>
References: <31074@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/31074/commits/3dd5d52b72f22edcd5555bed47862033c7187799
X-GitHub-Login: midchildan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../networking/instant-messengers/mikutter/shell.nix             | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/applications/networking/instant-messengers/mikutter/shell.nix b/pkgs/applications/networking/instant-messengers/mikutter/shell.nix
index efa57175b237..bc83767af32a 100644
--- a/pkgs/applications/networking/instant-messengers/mikutter/shell.nix
+++ b/pkgs/applications/networking/instant-messengers/mikutter/shell.nix
@@ -8,6 +8,7 @@ pkgs.stdenv.mkDerivation {
   ];
 
   shellHook = ''
+    export MIKUTTER_CONFROOT="/homeless-shelter"
     truncate --size 0 Gemfile.lock
     bundle lock
     bundle package --path=vendor/bundle --no-install
