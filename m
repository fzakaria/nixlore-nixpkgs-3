From: "joseph-long" <joseph-long@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: QEMU guest agent not available in OpenStack Nova image
Date: Thu, 08 Feb 2018 21:27:26 +0000
Message-ID: <34722.c364253764@nixpkgs.nixlore.dev>
In-Reply-To: <34722@nixpkgs.nixlore.dev>
References: <34722@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/34722#issuecomment-364253764
X-GitHub-Login: joseph-long
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Workaround

`enable-qemu-guest-agent.nix`
```
{config, pkgs, ...}:
{
  config = {
    # boot.kernelParams = [ "console=ttyS0" ];  ## Unclear if I can't see the console in the web UI because I'm missing this, or some other reason.
    environment.systemPackages = [ pkgs.qemu ];
    systemd.services.qemu-guest-agent = {
      description = "Run the QEMU Guest Agent";
      path = [ pkgs.qemu ];
      script = "qemu-ga";
      serviceConfig = {
        Restart = "always";
        RestartSec = 0;
      };
    };
    services.udev.extraRules = ''SUBSYSTEM=="virtio-ports", ATTR{name}=="org.qemu.guest_agent.0",  TAG+="systemd" ENV{SYSTEMD_WANTS}="qemu-guest-agent.service"'';
  };
}
```
then the command to build the image becomes
```
nix-build '<nixpkgs/nixos>' -A config.system.build.novaImage --arg configuration "{ imports = [ <nixpkgs/nixos/maintainers/scripts/openstack/nova-image.nix> ./enable-qemu-guest-agent.nix ]; }"
```
