From: "Eric Bailey" <eric@ericb.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] lilypond-with-fonts: fix typos
Date: Wed, 08 Mar 2017 05:03:30 +0000
Message-ID: <23626.patch.90c5c9d8c941@nixpkgs.nixlore.dev>
In-Reply-To: <23626@nixpkgs.nixlore.dev>
References: <23626@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/23626/commits/90c5c9d8c941254f2d8af6685d99ff277e864087
X-GitHub-Login: yurrriq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

In development, I experimented with file globs, for loops and making the
supplementary fonts optional. As such, the original PR ended up with a
dysfunctional combination.

This commit fully adopts the for loop approach, which I prefer, since failing
matches, e.g. missing supplementary-fonts/, won't cause a failure.
---
 pkgs/misc/lilypond/fonts.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/misc/lilypond/fonts.nix b/pkgs/misc/lilypond/fonts.nix
index 6ad4f06328d8..bb3487cd0a88 100644
--- a/pkgs/misc/lilypond/fonts.nix
+++ b/pkgs/misc/lilypond/fonts.nix
@@ -24,11 +24,11 @@ let
 
       installPhase = ''
         for f in {otf,supplementary-fonts}/**.{o,t}tf; do
-          install -Dt $out/otf -m755 otf/*
+          install -Dt $out/otf -m755 $f
         done
 
         for f in svg/**.{svg,woff}; do
-          install -Dt $out/svg -m755 svg/*
+          install -Dt $out/svg -m755 $f
         done
       '';
 
