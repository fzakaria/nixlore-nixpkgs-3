From: "Will Dietz" <w@wdtz.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] nixos/release: define tests.nginx-pagespeed
Date: Wed, 10 Jan 2018 17:16:22 +0000
Message-ID: <33708.patch.7f8181db6801@nixpkgs.nixlore.dev>
In-Reply-To: <33708@nixpkgs.nixlore.dev>
References: <33708@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/33708/commits/7f8181db6801a810c203ceac3c01d55849163188
X-GitHub-Login: dtzWill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Run this test, export so borg can invoke it.
---
 nixos/release.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/nixos/release.nix b/nixos/release.nix
index b778258da63d..6321051e8367 100644
--- a/nixos/release.nix
+++ b/nixos/release.nix
@@ -313,6 +313,7 @@ in rec {
   tests.nfs3 = callTest tests/nfs.nix { version = 3; };
   tests.nfs4 = callTest tests/nfs.nix { version = 4; };
   tests.nginx = callTest tests/nginx.nix { };
+  tests.nginx-pagespeed = callTest tests/nginx-pagespeed.nix { };
   tests.nghttpx = callTest tests/nghttpx.nix { };
   tests.leaps = callTest tests/leaps.nix { };
   tests.nsd = callTest tests/nsd.nix {};
