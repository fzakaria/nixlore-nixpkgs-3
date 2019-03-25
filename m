From: "rycee" <rycee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/17] dunst service: init [wip, stalled]
Date: Mon, 25 Mar 2019 20:26:33 +0000
Message-ID: <19183.rc268835607@nixpkgs.nixlore.dev>
In-Reply-To: <19183.patch.4ec2309bc762@nixpkgs.nixlore.dev>
References: <19183@nixpkgs.nixlore.dev> <19183.patch.4ec2309bc762@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/19183#discussion_r268835607
X-GitHub-Login: rycee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/desktops/dunst.nix b/nixos/modules/services/desktops/dunst.nix
> @@ -0,0 +1,457 @@
> [...]
> +  };
> +
> +
> +###### implementation
> +
> +  config = mkIf cfg.enable {
> +    environment.systemPackages = [ pkgs.dunst ];
> +    systemd.user.services.dunst = {

I'm curious, is this systemd service actually used for you? If you are in an X session with a running dunst, and run
```console
$ systemctl --user status dunst.service
```
does it show as active or inactive? I suspect it will show inactive since this is something I've been having difficulties with in Home Manager.
