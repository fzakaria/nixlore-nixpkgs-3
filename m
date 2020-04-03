From: "rizary" <rizary@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Refactoring nixpkgs using nixpkgs-fmt
Date: Fri, 03 Apr 2020 07:38:04 +0000
Message-ID: <84122.rc402791348@nixpkgs.nixlore.dev>
In-Reply-To: <84122@nixpkgs.nixlore.dev>
References: <84122@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/84122#discussion_r402791348
X-GitHub-Login: rizary
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/strings.nix b/lib/strings.nix
> @@ -639,9 +633,9 @@ rec {
>    # Obviously, it is a bit hacky to use fromJSON this way.
>    toInt = str:
>      let may_be_int = builtins.fromJSON str; in
> -    if builtins.isInt may_be_int
> -    then may_be_int
> -    else throw "Could not convert ${str} to int.";
> +      if builtins.isInt may_be_int

This shouldn't be indented
