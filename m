From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/nix-daemon: Organize buildMachine options with a submodule
Date: Thu, 11 Jun 2020 14:00:53 +0000
Message-ID: <83104.rc438809608@nixpkgs.nixlore.dev>
In-Reply-To: <83104.rc438455298@nixpkgs.nixlore.dev>
References: <83104@nixpkgs.nixlore.dev> <83104.rc438455298@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/83104#discussion_r438809608
X-GitHub-Login: Ericson2314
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

Great! Excited to see this get merged soon :)
