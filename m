From: "picnoir" <picnoir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linux: add policy routing config flag
Date: Sat, 29 Feb 2020 23:11:51 +0000
Message-ID: <81415.rc386062226@nixpkgs.nixlore.dev>
In-Reply-To: <81415.rc386062098@nixpkgs.nixlore.dev>
References: <81415@nixpkgs.nixlore.dev> <81415.rc386062098@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/81415#discussion_r386062226
X-GitHub-Login: picnoir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/kernel/common-config.nix b/pkgs/os-specific/linux/kernel/common-config.nix
> @@ -180,8 +180,12 @@ let
> [...]
>        INET_RAW_DIAG     = whenAtLeast "4.14" module;
>        INET_DIAG_DESTROY = whenAtLeast "4.9" yes;
> +    } // optionalAttrs (stdenv.hostPlatform.system == "aarch64-linux") {
> +      # Needed for policy routing. Present in x86 defaults, absent from the aarch64 ones
> +      CONFIG_IP_MULTIPLE_TABLES = yes;
>      };
>  
> +

Yet another instance of clumsy thumbs :D
