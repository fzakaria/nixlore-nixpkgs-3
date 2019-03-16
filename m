From: "peti" <peti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskellPackages.arbtt: 0.10.1 -> 2019-01-27, dontCheck
Date: Sat, 16 Mar 2019 16:14:32 +0000
Message-ID: <57585.rc266206478@nixpkgs.nixlore.dev>
In-Reply-To: <57585.patch.862c0d27011e@nixpkgs.nixlore.dev>
References: <57585@nixpkgs.nixlore.dev> <57585.patch.862c0d27011e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/57585#discussion_r266206478
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/haskell-modules/configuration-common.nix b/pkgs/development/haskell-modules/configuration-common.nix
> @@ -1154,7 +1154,15 @@ self: super: {
>  
>    xmonad-extras = doJailbreak super.xmonad-extras;
>  
> -  arbtt = doJailbreak super.arbtt;
> +  arbtt = overrideSrc (dontCheck super.arbtt) {

This is not a good idea. That override will hide all future updates `arbtt` receives. Unless there is some kind of plan how to prevent that from happening, I'd rather not commit a change like that unless there's very good reason to. 

Generally speaking, I'd very much prefer to lobby @nomeata to simply release a new Hackage version.
