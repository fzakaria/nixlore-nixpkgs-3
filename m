From: "peterhoeg" <peterhoeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/onedrive: init
Date: Wed, 22 Apr 2020 23:10:01 +0000
Message-ID: <77734.rc413393519@nixpkgs.nixlore.dev>
In-Reply-To: <77734.patch.8132886abdde@nixpkgs.nixlore.dev>
References: <77734@nixpkgs.nixlore.dev> <77734.patch.8132886abdde@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/77734#discussion_r413393519
X-GitHub-Login: peterhoeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/onedrive.nix b/nixos/modules/services/networking/onedrive.nix
> @@ -0,0 +1,88 @@
> [...]
> +
> +  # Poor man's type/typo safety
> +  systemdTargetList = [
> +    "network-online"  
> +    "multi-user"
> +  ];
> +
> +  systemdTargets = builtins.listToAttrs

this bit is needlessly complicated but it actually doesn't matter for reasons outlined below as it should just go.
