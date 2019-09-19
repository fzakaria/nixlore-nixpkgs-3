From: "avdv" <avdv@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wtf: No longer use vendored dependencies
Date: Thu, 19 Sep 2019 06:11:42 +0000
Message-ID: <68189.rc326002845@nixpkgs.nixlore.dev>
In-Reply-To: <68189.rc321630842@nixpkgs.nixlore.dev>
References: <68189@nixpkgs.nixlore.dev> <68189.rc321630842@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/68189#discussion_r326002845
X-GitHub-Login: avdv
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/wtf/default.nix b/pkgs/applications/misc/wtf/default.nix
> @@ -9,28 +9,23 @@ buildGoModule rec {
>    pname = "wtf";
>    version = "0.21.0";
>  
> +  overrideModAttrs = _oldAttrs : _oldAttrs // {
> +    preBuild = ''export GOPROXY="https://gocenter.io"'';

I am not sure, but I am also a bit out of my element here; not really using Go and not knowing its best practices.

At least, this is what the wtf project's build instructions advice. And the "immutable re-usable Go modules" part sounds quite interesting. But, I also hear that with newer Go versions, there will be an official proxy / modules server... ?!
