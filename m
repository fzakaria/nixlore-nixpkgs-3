From: "K900" <me@0upti.me>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?[PATCH_1/3]_cc-wrapper:_use_64=E2=80=90bit_file_and_time_types_?= =?utf-8?q?on_32=E2=80=90bit_platforms?=
Date: Sun, 25 Oct 2026 06:37:59 +0000
Message-ID: <578642.patch.67dafc1a7121@nixpkgs.nixlore.dev>
In-Reply-To: <578642@nixpkgs.nixlore.dev>
References: <578642@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/578642/commits/67dafc1a7121b767e5f4b6fe850fece30f2a890e
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is going to be such a great commit message when it’s
written. Seriously you’re hardly going to believe it. It’ll be
like, wow, this is such a good idea that I’m hitting the merge
button immediately. Retroactively, even. By the time you are reading
the commit message you will have already merged it into Nixpkgs
forever. It’ll be 2038 and everything will be great and it’ll
all be thanks to you.
---
 pkgs/build-support/cc-wrapper/default.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/pkgs/build-support/cc-wrapper/default.nix b/pkgs/build-support/cc-wrapper/default.nix
index 96671a6ea383..10913c85abdd 100644
--- a/pkgs/build-support/cc-wrapper/default.nix
+++ b/pkgs/build-support/cc-wrapper/default.nix
@@ -783,6 +783,12 @@ stdenvNoCC.mkDerivation {
       + optionalString includeFortifyHeaders' ''
         include "${fortifyIncludeFlag}" "${fortify-headers}/include" >> $out/nix-support/libc-cflags
       ''
+      # Hey, don’t merge this until Emily has written a really great
+      # comment here. It would be so embarrassing. Seriously, do you
+      # want this to end up in the Git log for all of eternity?
+      + optionalString (targetPlatform.libc == "glibc" && targetPlatform.is32bit) ''
+        echo '-D_FILE_OFFSET_BITS=64 -D_TIME_BITS=64' >> $out/nix-support/libc-cflags
+      ''
     )
 
     ##
