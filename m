From: "manveru" <manveru@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sup: remove
Date: Tue, 10 Sep 2019 15:35:30 +0000
Message-ID: <68416.rc322816457@nixpkgs.nixlore.dev>
In-Reply-To: <68416.rc322793258@nixpkgs.nixlore.dev>
References: <68416@nixpkgs.nixlore.dev> <68416.rc322793258@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/68416#discussion_r322816457
X-GitHub-Login: manveru
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/xapian/default.nix b/pkgs/development/libraries/xapian/default.nix
> @@ -37,7 +37,5 @@ let
>      };
>    };
>  in {
> -  # xapian-ruby needs 1.2.22 as of 2017-05-06
> -  xapian_1_2_22 = generic "1.2.22" "0zsji22n0s7cdnbgj0kpil05a6bgm5cfv0mvx12d8ydg7z58g6r6";

The gem was the last consumer for this library.
I considered adding `1.4.9`, since that's the last version of the `xapian-ruby` gem, but until there's anything using it I'd say we can wait for that.
