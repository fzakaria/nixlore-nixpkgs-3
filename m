From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/gitlab: Add support for secure secrets and more
Date: Wed, 07 Aug 2019 21:23:29 +0000
Message-ID: <66274.rc311769437@nixpkgs.nixlore.dev>
In-Reply-To: <66274.rc311653037@nixpkgs.nixlore.dev>
References: <66274@nixpkgs.nixlore.dev> <66274.rc311653037@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/66274#discussion_r311769437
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

If we buckle down on this I think we could get it done in time for `19.09` in a declarative way, without the need for escalated scripts. I'm happy to chip in.
