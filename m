From: "xeji" <xeji@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qemu-guest-agent: init module
Date: Fri, 20 Apr 2018 09:19:35 +0000
Message-ID: <39099.rc182993512@nixpkgs.nixlore.dev>
In-Reply-To: <39099.rc182750437@nixpkgs.nixlore.dev>
References: <39099@nixpkgs.nixlore.dev> <39099.rc182750437@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39099#discussion_r182993512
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

Creating a separate package turned out to be rather messy, so I put the quest agent in a separate output in #39212. With this merged, you can just use `qemu.ga` in your module.
