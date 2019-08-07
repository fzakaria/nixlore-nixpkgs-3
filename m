From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/gitlab: Add support for secure secrets and more
Date: Wed, 07 Aug 2019 16:40:42 +0000
Message-ID: <66274.rc311653037@nixpkgs.nixlore.dev>
In-Reply-To: <66274.r272088060@nixpkgs.nixlore.dev>
References: <66274@nixpkgs.nixlore.dev> <66274.r272088060@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/66274#discussion_r311653037
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/system/boot/systemd-unit-options.nix b/nixos/modules/system/boot/systemd-unit-options.nix
> @@ -263,12 +263,37 @@ in rec {
>        description = "Shell commands executed as the service's main process.";
>      };
>  
> +    scriptFullPrivileges = mkOption {

I fear this would encourage contributors to write more imperative code, instead of the declarative way that should be preferred in modules. I acknowledge there are cases where a script requires full privileges to run, but suggest that the situations where this is the case are few enough that the cons of this change outweigh the pros.

This comment applies to all `*FullPrivileges` options introduced.
