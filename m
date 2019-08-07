From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/gitlab: Add support for secure secrets and more
Date: Wed, 07 Aug 2019 19:32:30 +0000
Message-ID: <66274.rc311726307@nixpkgs.nixlore.dev>
In-Reply-To: <66274.rc311653037@nixpkgs.nixlore.dev>
References: <66274@nixpkgs.nixlore.dev> <66274.rc311653037@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/66274#discussion_r311726307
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

I'm always curious to see situations where something can't be achieved in a declarative way with NixOS because then we can see patterns emerge and come up with declarative solutions, like the author of `services.mysql.ensureDatabases` did.

Keep in mind that module local hacks can always be cleaned up, but once you add `*FullPrivileges` functions you're stuck with that interface for better or worse.
