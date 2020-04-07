From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/systemd-nspawn: reload or restart machines on config change
Date: Tue, 07 Apr 2020 14:18:19 +0000
Message-ID: <84608.rc404845383@nixpkgs.nixlore.dev>
In-Reply-To: <84608.rc404842775@nixpkgs.nixlore.dev>
References: <84608@nixpkgs.nixlore.dev> <84608.rc404842775@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/84608#discussion_r404845383
X-GitHub-Login: flokli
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

This is blocked on the systemd bump, which is blocked on some of the tests failing currently (more context in `#nixos-systemd`)
