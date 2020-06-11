From: "Valodim" <Valodim@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/nix-daemon: Organize buildMachine options with a submodule
Date: Thu, 11 Jun 2020 12:41:37 +0000
Message-ID: <83104.rc438752688@nixpkgs.nixlore.dev>
In-Reply-To: <83104.rc438455298@nixpkgs.nixlore.dev>
References: <83104@nixpkgs.nixlore.dev> <83104.rc438455298@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/83104#discussion_r438752688
X-GitHub-Login: Valodim
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/nix-daemon.nix b/nixos/modules/services/misc/nix-daemon.nix
> @@ -455,14 +514,14 @@ in
>        { enable = cfg.buildMachines != [];
>          text =
>            concatMapStrings (machine:
> -            "${if machine ? sshUser then "${machine.sshUser}@" else ""}${machine.hostName} "
> -            + machine.system or (concatStringsSep "," machine.systems)

Absolutely agreed! I don't know what I was thinking :) I'll fix it and bring this PR up to speed.
