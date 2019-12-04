From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] poppler: 0.81.0 -> 0.83.0
Date: Wed, 04 Dec 2019 22:34:48 +0000
Message-ID: <74558.c561870904@nixpkgs.nixlore.dev>
In-Reply-To: <74558@nixpkgs.nixlore.dev>
References: <74558@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/74558#issuecomment-561870904
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There are two more failures on staging-next:

* scribusUnstable, which I fixed in a46fa21e430 (nasty vendoring by the way)

* kitinerary
    There are patches upstream but they conflict with other changes
       * https://phabricator.kde.org/D25644
       * https://hydra.nixos.org/build/107777657/nixlog/1
       * https://github.com/KDE/kitinerary/commit/48e78469361f19d896460259b2956aeb2c1aae6f
       * perhaps we can ignore it for now new version of KDE for December should come soon.
```patch
diff --git a/pkgs/applications/kde/kitinerary.nix b/pkgs/applications/kde/kitinerary.nix
index 7da04f6e7c3..479c4ed0bbb 100644
--- a/pkgs/applications/kde/kitinerary.nix
+++ b/pkgs/applications/kde/kitinerary.nix
@@ -7,6 +7,27 @@
 mkDerivation {
   name = "kitinerary";
   patches = [
+    # Fix build with Poppler 0.82
+    (fetchpatch {
+      url = "https://github.com/KDE/kitinerary/commit/0f8b2babcc69c490ae6548bda7ceeb1ffd27a9e3.patch";
+      sha256 = "0fx1hiqk16jyb0ih695fidyjqm9yj60lxrd3cs58iyc75kgws040";
+    })
+    (fetchpatch {
+      url = "https://github.com/KDE/kitinerary/commit/071c6b558813d2778158781574a27aea47af5762.patch";
+      sha256 = "0sj7prprak0iwq2av4k2a0r56cx0cv7b96nkybj4nngl6y7k92af";
+    })
+    (fetchpatch {
+      url = "https://github.com/KDE/kitinerary/commit/b51e08cf544814100c21875f63d93a08c5f97c49.patch";
+      sha256 = "0ryz11ssvf00hvkrvwkrg4dvhaxlcizhi0cr40hfxlblh3pyzpnr";
+    })
+    (fetchpatch {
+      url = "https://github.com/KDE/kitinerary/commit/0aad35fb31cbb27799065de9207283f8e814c438.patch";
+      sha256 = "09djphr03cviimxdf113g92afv9kb9ch37l56xah41lh78phc5i7";
+    })
+    (fetchpatch {
+      url = "https://github.com/KDE/kitinerary/commit/5e001bf0cc7651c4cbc2c43f4fc14e41bbfc71d6.patch";
+      sha256 = "02imbjycy6zgxdnbchpha72nidbiqcgi6jfw4qpn7c3l717r3yq5";
+    })
     # Fix build with Poppler 0.83
     # https://phabricator.kde.org/D25644
     (fetchpatch {
```
