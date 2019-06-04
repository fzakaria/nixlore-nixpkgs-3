From: "dtzWill" <dtzWill@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] inter: 3.5 -> 3.7
Date: Tue, 04 Jun 2019 05:50:30 +0000
Message-ID: <62352.rc290134121@nixpkgs.nixlore.dev>
In-Reply-To: <62352.rc289597495@nixpkgs.nixlore.dev>
References: <62352@nixpkgs.nixlore.dev> <62352.rc289597495@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/62352#discussion_r290134121
X-GitHub-Login: dtzWill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/data/fonts/inter/default.nix b/pkgs/data/fonts/inter/default.nix
> @@ -1,7 +1,7 @@
>  { lib, fetchzip }:
>  
>  let
> -  version = "3.5";
> +  version = "3.7";
>  in fetchzip {
>    name = "inter-${version}";

I didn't think fetchzip recognized `pname`, I'll check now and yes if so then that sounds good.

As for fetchFromGitHub--that will work if the sources have the needed files but sometimes (esp re:fonts) there are downloads attached to a release that are basically "built" (although AFAIK they're whatever they want to put, but you know) and these can't be fetched with fetchFromGitHub.  Well at least AFAIK/in the past :).
