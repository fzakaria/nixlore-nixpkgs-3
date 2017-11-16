From: "Profpatsch" <Profpatsch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lib: add isInStore and isPath, slighly change isStorePath
Date: Thu, 16 Nov 2017 13:08:58 +0000
Message-ID: <31715.rc151408071@nixpkgs.nixlore.dev>
In-Reply-To: <31715.rc151389441@nixpkgs.nixlore.dev>
References: <31715@nixpkgs.nixlore.dev> <31715.rc151389441@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/31715#discussion_r151408071
X-GitHub-Login: Profpatsch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/types.nix b/lib/types.nix
> @@ -219,8 +219,7 @@ rec {
>  
>      path = mkOptionType {
>        name = "path";
> -      # Hacky: there is no ‘isPath’ primop.
> -      check = x: builtins.substring 0 1 (toString x) == "/";
> +      check = x: isString x || isPath x;

> As-is, wouldn't some nonsense value like "$%^&*" be accepted, as long as it is a string?

Yeah, that seems to be the case. Is that intended?
