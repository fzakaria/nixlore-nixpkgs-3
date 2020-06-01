From: "zimbatm" <zimbatm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Refactor Synapse plugins, add matrix-synapse-pam
Date: Mon, 01 Jun 2020 07:58:19 +0000
Message-ID: <70327.rc433093849@nixpkgs.nixlore.dev>
In-Reply-To: <70327.patch.9f0da72abc39@nixpkgs.nixlore.dev>
References: <70327@nixpkgs.nixlore.dev> <70327.patch.9f0da72abc39@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/70327#discussion_r433093849
X-GitHub-Login: zimbatm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -4327,7 +4327,8 @@ in
>  
>    makebootfat = callPackage ../tools/misc/makebootfat { };
>  
> -  matrix-synapse = callPackage ../servers/matrix-synapse { };
> +  matrix-synapse = python3.pkgs.callPackage ../servers/matrix-synapse { };
> +  matrix-synapse-plugins = matrix-synapse.python.pkgs.callPackage ../servers/matrix-synapse/plugins { };

```suggestion
  matrix-synapse-plugins = recurseIntoAttrs (matrix-synapse.python.pkgs.callPackage ../servers/matrix-synapse/plugins { });
```
