From: "samueldr" <samueldr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linux: add policy routing config flag
Date: Sun, 01 Mar 2020 02:10:48 +0000
Message-ID: <81415.rc386070107@nixpkgs.nixlore.dev>
In-Reply-To: <81415.patch.6896b1cb1de8@nixpkgs.nixlore.dev>
References: <81415@nixpkgs.nixlore.dev> <81415.patch.6896b1cb1de8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/81415#discussion_r386070107
X-GitHub-Login: samueldr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/kernel/common-config.nix b/pkgs/os-specific/linux/kernel/common-config.nix
> @@ -180,6 +180,9 @@ let
>        INET_UDP_DIAG     = module;
>        INET_RAW_DIAG     = whenAtLeast "4.14" module;
>        INET_DIAG_DESTROY = whenAtLeast "4.9" yes;
> +    } // optionalAttrs (stdenv.hostPlatform.system == "aarch64-linux") {
> +      # Needed for policy routing. Present in x86 defaults, absent from the aarch64 ones
> +      CONFIG_IP_MULTIPLE_TABLES = yes;

Two issues:

 * [ ] Options here drop the `CONFIG_` prefix
 * [ ] As in https://github.com/NixOS/nixpkgs/pull/67855/files we should just enable it outright, no need to filter for aarch64.
