From: "pasqui23" <pasqui23@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] [WIP]nixos/firejail:added program.firejail.firecfg option
Date: Wed, 10 Jul 2019 13:35:21 +0000
Message-ID: <64448.rc302067911@nixpkgs.nixlore.dev>
In-Reply-To: <64448.rc301321819@nixpkgs.nixlore.dev>
References: <64448@nixpkgs.nixlore.dev> <64448.rc301321819@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/64448#discussion_r302067911
X-GitHub-Login: pasqui23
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

Yes,it does have a `--bindir` option that does exactly that.
However,now it expects a username(see https://github.com/netblue30/firejail/blob/5e09cfb4f901d944c0418fcb041d4e96448028a2/src/firecfg/main.c#L286 )
How do I get the name of the current builder?
