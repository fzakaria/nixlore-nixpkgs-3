From: "timor" <timor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Slic3r: 1.2.9 -> 1.3.0-dev
Date: Fri, 08 Sep 2017 12:51:46 +0000
Message-ID: <28958.rc137782467@nixpkgs.nixlore.dev>
In-Reply-To: <28958.rc137631787@nixpkgs.nixlore.dev>
References: <28958@nixpkgs.nixlore.dev> <28958.rc137631787@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/28958#discussion_r137782467
X-GitHub-Login: timor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/perl-packages.nix b/pkgs/top-level/perl-packages.nix
> @@ -11946,6 +11946,7 @@ let self = _self // overrides; _self = with self; {
>        description = "Networking constants and support functions";
>        license = with stdenv.lib.licenses; [ artistic1 gpl1Plus ];
>      };
> +    doCheck = false;

I am not sure myself, it seems that this is a pretty old issue (see 70f0d79d063c665a9fd46d5bd38391f940f0430f), but I am unable to track what happened to those ancient disabled tests.  Is there still a mechanism to disable only selected tests?
