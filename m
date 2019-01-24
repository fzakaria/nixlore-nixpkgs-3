From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/duplicity: init
Date: Thu, 24 Jan 2019 20:52:54 +0000
Message-ID: <53463.rc250772284@nixpkgs.nixlore.dev>
In-Reply-To: <53463.patch.7a878660a7f0@nixpkgs.nixlore.dev>
References: <53463@nixpkgs.nixlore.dev> <53463.patch.7a878660a7f0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/53463#discussion_r250772284
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/backup/duplicity.nix b/nixos/modules/services/backup/duplicity.nix
> @@ -0,0 +1,146 @@
> [...]
> +let
> +  cfg = config.services.duplicity;
> +
> +  stateDirectory = "/var/lib/duplicity";
> +
> +  hasLocalTarget = hasPrefix "file://" cfg.targetUrl;
> +
> +  localTarget = removePrefix "file://" cfg.targetUrl;

I think it would be nicer to combine these two:
```nix
let
  localTarget = if hasPrefix "file://" cfg.targetUrl
    then removePrefix "file://" cfg.targetUrl else null;
in {}
```

You can then do a null check to see if it's a local target.
