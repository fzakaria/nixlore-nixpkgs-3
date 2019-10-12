From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] nvidia: prime render offload
Date: Sat, 12 Oct 2019 20:38:36 +0000
Message-ID: <66601.rc334252548@nixpkgs.nixlore.dev>
In-Reply-To: <66601.r301021765@nixpkgs.nixlore.dev>
References: <66601@nixpkgs.nixlore.dev> <66601.r301021765@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/66601#discussion_r334252548
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/rename.nix b/nixos/modules/rename.nix
> @@ -284,6 +284,12 @@ with lib;
>      (mkRemovedOptionModule [ "services" "redis" "appendOnlyFilename" ] "This option was never used.")
>      (mkRemovedOptionModule [ "services" "redis" "pidFile" ] "This option was removed.")
>  
> +    # Nvidia
> +    (mkRemovedOptionModule [ "hardware" "nvidia" "optimus_prime" "enable" ] [ "hardware" "nvidia" "prime" "sync" "enable" ])
> +    (mkRemovedOptionModule [ "hardware" "nvidia" "optimus_prime" "allowExternalGpu" ] [ "hardware" "nvidia" "prime" "sync" "allowExternalGpu" ])
> +    (mkRemovedOptionModule [ "hardware" "nvidia" "optimus_prime" "nvidiaBusId" ] [ "hardware" "nvidia" "prime" "nvidiaBusId" ])
> +    (mkRemovedOptionModule [ "hardware" "nvidia" "optimus_prime" "intelBusId" ] [ "hardware" "nvidia" "prime" "intelBusId" ])

These should be `mkRenamedOptionModule`, otherwise there will be an errors
`error: cannot coerce a list to a string`
for those using old options (as `mkRemovedOptionModule` expect string instead of list as its second argument)
