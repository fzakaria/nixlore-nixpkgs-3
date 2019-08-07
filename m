From: "talyz" <talyz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/gitlab: Add support for secure secrets and more
Date: Wed, 07 Aug 2019 21:19:10 +0000
Message-ID: <66274.rc311767802@nixpkgs.nixlore.dev>
In-Reply-To: <66274.rc311653037@nixpkgs.nixlore.dev>
References: <66274@nixpkgs.nixlore.dev> <66274.rc311653037@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/66274#discussion_r311767802
X-GitHub-Login: talyz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/system/boot/systemd-unit-options.nix b/nixos/modules/system/boot/systemd-unit-options.nix
> @@ -263,12 +263,37 @@ in rec {
>        description = "Shell commands executed as the service's main process.";
>      };
>  
> +    scriptFullPrivileges = mkOption {

That's true - I guess one way forward would be to convert this into a local hack and look at cleaning it up later, since I would prefer if this could be done in time for 19.09...
