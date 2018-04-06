From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixpkgs module: Clean up platform options
Date: Fri, 06 Apr 2018 00:27:05 +0000
Message-ID: <38485.rc179634942@nixpkgs.nixlore.dev>
In-Reply-To: <38485.patch.c6f7d4367894@nixpkgs.nixlore.dev>
References: <38485@nixpkgs.nixlore.dev> <38485.patch.c6f7d4367894@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38485#discussion_r179634942
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/dysnomia.nix b/nixos/modules/services/misc/dysnomia.nix
> @@ -158,7 +158,7 @@ in
>      
>      dysnomia.properties = {
>        hostname = config.networking.hostName;
> -      system = if config.nixpkgs.system == "" then builtins.currentSystem else config.nixpkgs.system;
> +      inherit (config.nixpkgs.localSystem) system;

Don't need fallback cause I added default one in module.
