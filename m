From: "matthiasbeyer" <matthiasbeyer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nheko: 0.6.3 -> 0.6.4, mtxclient: 0.2.0 -> 0.2.1
Date: Wed, 19 Jun 2019 13:18:53 +0000
Message-ID: <63515.rc295291639@nixpkgs.nixlore.dev>
In-Reply-To: <63515.rc295280965@nixpkgs.nixlore.dev>
References: <63515@nixpkgs.nixlore.dev> <63515.rc295280965@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/63515#discussion_r295291639
X-GitHub-Login: matthiasbeyer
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

So it seems that the comment is there to tell the next person looking at the package that the hashes in `rev` are imported from that `CMakeLists` file...

I'd rather put this note in the commit message, which is (IMO, tbh) the first place to look at when curious about such a thing... not in the file itself at some other place...

Maybe someone else has a different opinion though...
