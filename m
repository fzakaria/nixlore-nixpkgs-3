From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] valgrind: fix cross compilation
Date: Tue, 29 Dec 2026 02:54:17 +0000
Message-ID: <607805.c8172284983@nixpkgs.nixlore.dev>
In-Reply-To: <607805@nixpkgs.nixlore.dev>
References: <607805@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/607805#issuecomment-8172284983
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hit the same issue with `pkgsCross.ppc64-elfv1.valgrind-light` (needed for `pkgsCross.ppc64-elfv1.mesa`, which I'm trying to fix). Have more or less the same change, just with the patch in a different spot of the list & applied unconditionally to avoid bitrot (new release from 2 weeks ago didn't have the fix backported).

```patch
diff --git a/pkgs/by-name/va/valgrind/package.nix b/pkgs/by-name/va/valgrind/package.nix
index 1ff9b06ef834..61fa740f4a56 100644
--- a/pkgs/by-name/va/valgrind/package.nix
+++ b/pkgs/by-name/va/valgrind/package.nix
@@ -28,6 +28,14 @@ stdenv.mkDerivation (finalAttrs: {
       hash = "sha256-WfkLKR/h1J1NBHUFv0rlfhuWP4mc3SsQzTnTo7ij9Ps=";
     })
 
+    # Fix cross-compilation
+    (fetchpatch {
+      name = "do-not-fail-the-arm64-test-probes-when-cross-compiling.patch";
+      url = "https://sourceware.org/git/?p=valgrind.git;a=patch;h=74e91f2970fc90a76f616c679a81b98e1f303257";
+      excludes = [ "NEWS" ];
+      hash = "sha256-ESIF3kvjtBKT21IY5u9P25oS18gj/Hvw3ZY+SUDWC8s=";
+    })
+
     # Fix checks on Musl.
     # https://bugs.kde.org/show_bug.cgi?id=453929
     (fetchpatch {
```

I'd prefer to have the patch applied unconditionally, but I don't rely on this getting fixed very urgently. Merging this as-is to master then dropping the condition in a change to staging wouldn't be to hard either…

Letting the maintainer have a chance to review this. If they're unavailable, ping me and I'll approve this for merging.
