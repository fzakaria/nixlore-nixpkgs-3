From: "D4ndellion" <D4ndellion@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: IndexDB still broken on Firefox 71
Date: Sat, 04 Jan 2020 12:55:22 +0000
Message-ID: <76899.c570783364@nixpkgs.nixlore.dev>
In-Reply-To: <76899@nixpkgs.nixlore.dev>
References: <76899@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/76899#issuecomment-570783364
X-GitHub-Login: D4ndellion
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @dali99 @maralorn: are either of you able to test the above linked upstream patch on 19.09? I do not have any use-case that requries that triggers said bugs :/

I cloned nixpkgs and applied this diff to the nixos 19.09 branch before running `nix-build $NIXPKGS -A firefox`

```
diff --git a/pkgs/applications/networking/browsers/firefox/common.nix b/pkgs/applications/networking/browsers/firefox/common.nix
index a6d57ae8edd..2609f154b27 100644
--- a/pkgs/applications/networking/browsers/firefox/common.nix
+++ b/pkgs/applications/networking/browsers/firefox/common.nix
@@ -116,7 +116,12 @@ let
       url = "https://raw.githubusercontent.com/archlinuxarm/PKGBUILDs/09c7fa0dc1d87922e3b464c0fa084df1227fca79/extra/firefox/build-arm-libopus.patch";
       sha256 = "1zg56v3lc346fkzcjjx21vjip2s9hb2xw4pvza1dsfdnhsnzppfp";
     })
-  ] ++ lib.optional (lib.versionAtLeast ffversion "71") ./fix-ff71-lto.patch
+  ]
+  ++ lib.optional (lib.versionAtLeast ffversion "71")
+    (fetchpatch {
+      url = "https://phabricator.services.mozilla.com/D56873?download=true";
+      sha256 = "02dwd8mqx9rbm2d36ac2w1chmycygmcd5g1plbgbj577ghkv1fj6";
+    })
   ++ patches;
 
   nss_pkg = if lib.versionAtLeast ffversion "71" then nss_3_47_1 else nss;
```

But running the resulting binary still makes encryption not work. Though I have a sneaking suspicion this is for an unrelated issue in how I tested this. (I think the profile directory is wrong (unwritable)) so a pointer to how I'm supposed to test firefox builds would be much appreciated!

> For people in need of a workaround in the meantime, nixpkgs.firefox-beta-bin (72.0b4) fixed the issue for me.

Just to confirm this is compatible with your profile right?
