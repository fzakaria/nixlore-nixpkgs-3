From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] [WIP]nixos/firejail:added program.firejail.firecfg option
Date: Mon, 08 Jul 2019 22:11:54 +0000
Message-ID: <64448.rc301321819@nixpkgs.nixlore.dev>
In-Reply-To: <64448.patch.e4cf94c1fbbc@nixpkgs.nixlore.dev>
References: <64448@nixpkgs.nixlore.dev> <64448.patch.e4cf94c1fbbc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/64448#discussion_r301321819
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/programs/firejail.nix b/nixos/modules/programs/firejail.nix
> @@ -39,9 +44,15 @@ in {
> [...]
>  
> -    environment.systemPackages = [ wrappedBins ];
> +    environment.systemPackages = [ wrappedBins ] ++ optional cfg.firecfg fj;
> +
> +    environment.extraSetup = optionalString cfg.firecfg ''
> +      mkdir tmp
> +      cp -r $out tmp
> +      chroot tmp firecfg

I don't think chroot could ever work in a Nix builder as it requires root. You might be able to use unshare, however: http://man7.org/linux/man-pages/man1/unshare.1.html

In this cast though, I think it might be best to patch firecfg to support a ```--prefix``` option that it can look in instead of ```/usr```.
