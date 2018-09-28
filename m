From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nextcloud module: init
Date: Fri, 28 Sep 2018 06:57:14 +0000
Message-ID: <47159.rc221157151@nixpkgs.nixlore.dev>
In-Reply-To: <47159.patch.ebd38185c8f5@nixpkgs.nixlore.dev>
References: <47159@nixpkgs.nixlore.dev> <47159.patch.ebd38185c8f5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47159#discussion_r221157151
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/nextcloud/basic.nix b/nixos/tests/nextcloud/basic.nix
> @@ -0,0 +1,61 @@
> [...]
> +
> +  };
> +
> +  testScript = let
> +    diffSharedFile = pkgs.writeScript "diff-shared-file" ''
> +      #!${pkgs.stdenv.shell}
> +      echo "waiting for FUSE..."
> +      sleep 10

cc @xeji 

Could you do something like:

```
while ! mountpoint -q /mnt; do
  sleep 0.1
end
```

I am pretty sure 10 seconds will be not enough at some point under heavy load.
