From: "xeji" <xeji@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qemu-guest-agent: init module
Date: Mon, 23 Apr 2018 09:35:18 +0000
Message-ID: <39099.rc183330663@nixpkgs.nixlore.dev>
In-Reply-To: <39099.rc182750437@nixpkgs.nixlore.dev>
References: <39099@nixpkgs.nixlore.dev> <39099.rc182750437@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39099#discussion_r183330663
X-GitHub-Login: xeji
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/virtualisation/qemu-guest-agent.nix b/nixos/modules/virtualisation/qemu-guest-agent.nix
> @@ -0,0 +1,38 @@
> [...]
> +  config = mkIf cfg.enable (mkMerge [
> +    {
> +
> +      services.udev.extraRules = ''
> +        SUBSYSTEM=="virtio-ports", ATTR{name}=="org.qemu.guest_agent.0", TAG+="systemd" ENV{SYSTEMD_WANTS}="qemu-guest-agent.service"
> +      '';
> +
> +      environment.systemPackages = [ pkgs.qemu ];

> Should I use another option qemuPackage ?

You could do that but not sure I'm not sure that's necessary. If you use `qemu.ga` in the guest config, it should only install the small `ga` output.
