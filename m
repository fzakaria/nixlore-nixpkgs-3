From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos: enrich systemd.nspawn.* options
Date: Mon, 13 Jul 2020 21:19:52 +0000
Message-ID: <74316.rc453939485@nixpkgs.nixlore.dev>
In-Reply-To: <74316.patch.701dec44f329@nixpkgs.nixlore.dev>
References: <74316@nixpkgs.nixlore.dev> <74316.patch.701dec44f329@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/74316#discussion_r453939485
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/system/boot/systemd-nspawn.nix b/nixos/modules/system/boot/systemd-nspawn.nix
> @@ -105,29 +226,46 @@ in {
> [...]
> +      { systemd.targets.multi-user.wants = [ "machines.target" ]; }
> +      (mkIf config.systemd.disableUnprivilegedNspawn {
> +        # Workaround for https://github.com/NixOS/nixpkgs/pull/67232#issuecomment-531315437 and https://github.com/systemd/systemd/issues/13622
> +        # Once systemd fixes this upstream, we can re-enable -U
> +        systemd.services."systemd-nspawn@".serviceConfig.ExecStart = [
> +          ""  # deliberately empty. signals systemd to override the ExecStart
> +          # Only difference between upstream is that we do not pass the -U flag
> +          "${config.systemd.package}/bin/systemd-nspawn --quiet --keep-unit --boot --link-journal=try-guest --network-veth --settings=override --machine=%i"

@flokli do you know if the systemd bug which made this necessary is fixed? Also, I'd prefer to set `disableUnprivilegedNspawn` to `true` by default since it's been a valid workaround for us.
