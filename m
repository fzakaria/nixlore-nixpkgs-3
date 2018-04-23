From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qemu-guest-agent: init module
Date: Mon, 23 Apr 2018 01:00:57 +0000
Message-ID: <39099.rc183259296@nixpkgs.nixlore.dev>
In-Reply-To: <39099.rc182750437@nixpkgs.nixlore.dev>
References: <39099@nixpkgs.nixlore.dev> <39099.rc182750437@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39099#discussion_r183259296
X-GitHub-Login: teto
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

thanks for the agent
Regarding your comment
> It's a hard reference to standard qemu. We have several variants like qemu_test and qemu_kvm, and it is difficult to tell from the guest config which one the host will use to run the vm. So this may build/download an additional qemu version ... just for the guest-agent.

How do you propose to solve it ?
Should I use another option qemuPackage ?
