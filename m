From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] dockerTools: Pin go to 1.9
Date: Sun, 25 Feb 2018 17:01:17 +0000
Message-ID: <35539.rc170459186@nixpkgs.nixlore.dev>
In-Reply-To: <35539.patch.d61a6324616a@nixpkgs.nixlore.dev>
References: <35539@nixpkgs.nixlore.dev> <35539.patch.d61a6324616a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35539#discussion_r170459186
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -121,7 +121,7 @@ with pkgs;
>  
>    dieHook = makeSetupHook {} ../build-support/setup-hooks/die.sh;
>  
> -  dockerTools = callPackage ../build-support/docker { };
> +  dockerTools = callPackage ../build-support/docker { go = go_1_9; };

Can you also downgrade docker's go version and add this link as reference to both? https://github.com/moby/moby/pull/35739
