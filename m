From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nheko: 0.6.3 -> 0.6.4, mtxclient: 0.2.0 -> 0.2.1
Date: Wed, 19 Jun 2019 13:31:52 +0000
Message-ID: <63515.rc295298260@nixpkgs.nixlore.dev>
In-Reply-To: <63515.rc295280965@nixpkgs.nixlore.dev>
References: <63515@nixpkgs.nixlore.dev> <63515.rc295280965@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/63515#discussion_r295298260
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/instant-messengers/nheko/default.nix b/pkgs/applications/networking/instant-messengers/nheko/default.nix
> @@ -1,8 +1,10 @@
>  { lib, stdenv, fetchFromGitHub
>  , cmake, cmark, lmdb, qt5, qtmacextras, mtxclient
> -, boost, spdlog, olm, pkgconfig
> +, boost, spdlog, olm, pkgconfig, nlohmann_json
>  }:
>  
> +# These hashes and revisions are based on those from here:
> +# https://github.com/Nheko-Reborn/nheko/blob/v0.6.4/deps/CMakeLists.txt#L52

Although I'm a beginner Nix user, I did understand what these lines meant - I figured these are dependencies pulled manually by the Nix build system. Therefor, I figured that I may need to update these as well according to the new version's requirement. My first attempt was to search in nheko's source tree for any mention of what specific version does it pull. At first I thought these will be git submodules versions but then I've reached that `CMakeLists.txt` file and found these revisions' hashes.

My opinion is that when someone will want to update Nheko to 7.0.0, hopefully he will see this comment which importantly has a v0.6.4 URL, and will check if the revisions have had an update in 7.0.0.

Additionally, not every contributor's `git blame` skills are good enough that he will easily find the original commit message (not mine) that added these dependencies which have hopefully (I haven't checked that myself) mentioned where did the revisions came from.
