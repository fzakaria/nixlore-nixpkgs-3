From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lib/strings.nix: fixes & additions
Date: Sun, 06 May 2018 22:46:49 +0000
Message-ID: <40048.rc186305646@nixpkgs.nixlore.dev>
In-Reply-To: <40048.patch.b5dc592c0813@nixpkgs.nixlore.dev>
References: <40048@nixpkgs.nixlore.dev> <40048.patch.b5dc592c0813@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40048#discussion_r186305646
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/strings.nix b/lib/strings.nix
> @@ -126,6 +126,18 @@ rec {
>    */
>    makePerlPath = makeSearchPathOutput "lib" "lib/perl5/site_perl";
>  
> +  /* Construct an XDG path. Suitable to use as XDG_DATA_DIRS.
> +  */
> +  makeXdgPath = makeSearchPathOutput "xdg" "share";

This should probably be named `makeDatadirPath`. I would expect XDG path to be `etc/xdg` or `share/xdg`. Also why are you using the `xdg` output, `datadir` is usually in `out`?
