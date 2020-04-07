From: "arianvp" <arianvp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/systemd-nspawn: reload or restart machines on config change
Date: Tue, 07 Apr 2020 14:14:56 +0000
Message-ID: <84608.rc404842775@nixpkgs.nixlore.dev>
In-Reply-To: <84608.patch.09a99d2f0c12@nixpkgs.nixlore.dev>
References: <84608@nixpkgs.nixlore.dev> <84608.patch.09a99d2f0c12@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/84608#discussion_r404842775
X-GitHub-Login: arianvp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/system/boot/systemd-nspawn.nix b/nixos/modules/system/boot/systemd-nspawn.nix
> @@ -126,7 +153,7 @@ in {
>            systemd.services."systemd-nspawn@".serviceConfig.ExecStart = [ 
>              ""  # deliberately empty. signals systemd to override the ExecStart
>              # Only difference between upstream is that we do not pass the -U flag
> -            "${config.systemd.package}/bin/systemd-nspawn --quiet --keep-unit --boot --link-journal=try-guest --network-veth --settings=override --machine=%i"
> +            "${config.systemd.package}/bin/systemd-nspawn --quiet --boot --link-journal=try-guest --network-veth --settings=override --machine=%i"

Removing `--keep-unit` here shouldn't be necessary here anymore since v245 given you already have `KillSignal = "SIGRTMIN+3";` .  We really ought to test if these issues are fixed in 245 and otherwise update the upstream systemd ticket
