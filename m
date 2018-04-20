From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qemu-guest-agent: init module
Date: Fri, 20 Apr 2018 01:27:50 +0000
Message-ID: <39099.rc182926238@nixpkgs.nixlore.dev>
In-Reply-To: <39099.rc182750437@nixpkgs.nixlore.dev>
References: <39099@nixpkgs.nixlore.dev> <39099.rc182750437@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39099#discussion_r182926238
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

I agree, in fact I had started writing the package qemu-agent before realizing it was already in the package. I am not sure how easy it is to generate just the Qemu agent, I wouldn't mind someone else doing it (or I can try later but I am short on time this month).
