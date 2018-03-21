From: "oxzi" <oxzi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openrct2: 0.1.1 -> 0.1.2
Date: Wed, 21 Mar 2018 10:19:13 +0000
Message-ID: <37537.c374889952@nixpkgs.nixlore.dev>
In-Reply-To: <37537@nixpkgs.nixlore.dev>
References: <37537@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37537#issuecomment-374889952
X-GitHub-Login: oxzi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for your PR!

OpenRCT2 also depends on the  [title-sequences](https://github.com/OpenRCT2/title-sequences/)-code which was fetched as `title-sequences-src`. However, this repository also bumped to a new version which was specified in OpenRCT2's [new version](https://github.com/OpenRCT2/OpenRCT2/commit/9e95488d6329eb2f9dc5944e5f5b5b77a47cfa29).

I'm going to paste the necessary diff in this comment because there is no option to push code to your branch for me.

```diff
diff --git a/pkgs/games/openrct2/default.nix b/pkgs/games/openrct2/default.nix
index 9657bce958e..e34f29300ab 100644
--- a/pkgs/games/openrct2/default.nix
+++ b/pkgs/games/openrct2/default.nix
@@ -17,8 +17,8 @@ let
   title-sequences-src = fetchFromGitHub {
     owner = "OpenRCT2";
     repo = "title-sequences";
-    rev = "v0.1.0";
-    sha256 = "17c926lhby90ilvyyl6jsiy0df8dw5jws97xigp3x8hddhvv7c16";
+    rev = "v0.1.2";
+    sha256 = "1yb1ynkfmiankii3fngr9km5wbc07rp30nh0apkj6wryrhy7imgm";
   };
 in
 stdenv.mkDerivation rec {
```
