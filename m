From: "xeji" <xeji@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qemu-guest-agent: init module
Date: Thu, 26 Apr 2018 16:46:24 +0000
Message-ID: <39099.rc184458052@nixpkgs.nixlore.dev>
In-Reply-To: <39099.patch.ca0604190e44@nixpkgs.nixlore.dev>
References: <39099@nixpkgs.nixlore.dev> <39099.patch.ca0604190e44@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39099#discussion_r184458052
X-GitHub-Login: xeji
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/virtualisation/qemu-guest-agent.nix b/nixos/modules/virtualisation/qemu-guest-agent.nix
> @@ -0,0 +1,36 @@
> [...]
> +      services.udev.extraRules = ''
> +        SUBSYSTEM=="virtio-ports", ATTR{name}=="org.qemu.guest_agent.0", TAG+="systemd" ENV{SYSTEMD_WANTS}="qemu-guest-agent.service"
> +      '';
> +
> +      systemd.services.qemu-guest-agent = {
> +        description = "Run the QEMU Guest Agent";
> +        serviceConfig = {
> +          ExecStart = "${pkgs.kvm}/bin/qemu-ga";

Please use `${pkgs.kvm.ga}/bin/qemu-ga`. The guest needs only the guest agent, not the full package.
