From: "layus" <layus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/17] [wip] kernel: attempt to rerun unpackPhase if sthg fishy (e.g. buildRoot unset)
Date: Tue, 14 Nov 2017 11:18:46 +0000
Message-ID: <31463.rc150804926@nixpkgs.nixlore.dev>
In-Reply-To: <31463.patch.8a2a39f0ca2a@nixpkgs.nixlore.dev>
References: <31463@nixpkgs.nixlore.dev> <31463.patch.8a2a39f0ca2a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/31463#discussion_r150804926
X-GitHub-Login: layus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/kernel/manual-config.nix b/pkgs/os-specific/linux/kernel/manual-config.nix
> @@ -103,7 +103,16 @@ let
>  
>        configurePhase = ''
>          runHook preConfigure
> +        if [ -z "$buildRoot" ]; then

This should go into the shellHook attribute. The shellHook is executed at the begining of every nix-shell invocation.
