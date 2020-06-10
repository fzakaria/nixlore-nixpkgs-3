From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/nix-daemon: Organize buildMachine options with a submodule
Date: Wed, 10 Jun 2020 23:08:19 +0000
Message-ID: <83104.rc438455298@nixpkgs.nixlore.dev>
In-Reply-To: <83104.patch.5395397fd6ab@nixpkgs.nixlore.dev>
References: <83104@nixpkgs.nixlore.dev> <83104.patch.5395397fd6ab@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/83104#discussion_r438455298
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

I am very against using `builtins.currentSystem` here, not just because it is impure, but because we are describing *other* systems---what the current system is is by-definition irrelevant!
