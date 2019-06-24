From: "layus" <layus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Mptcp kernel updates
Date: Mon, 24 Jun 2019 22:11:27 +0000
Message-ID: <63713.c505201157@nixpkgs.nixlore.dev>
In-Reply-To: <63713@nixpkgs.nixlore.dev>
References: <63713@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/63713#issuecomment-505201157
X-GitHub-Login: layus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It would be nice if we could have a simple nixos test for mptcp.

I have it mostly working, but for some reason mptcp is not detected by amiusingmptcp.de

here is my code

```nix
# mptcp.nix

{pkgs, ...}:
{
  imports = [ ./minimal.nix ];

  boot.kernelPackages = pkgs.linuxPackages_mptcp;

  environment.systemPackages = [
    pkgs.jshon
    pkgs.curl
  ];
  programs.bash.interactiveShellInit = with pkgs; ''
    amiusingmptcp() { ${curl.bin}/bin/curl 'http://amiusingmptcp.de/v1/check_connection' -qs | ${jshon}/bin/jshon -e proc -e mptcp; }
  '';

  virtualisation.qemu.networkingOptions = [
    # Replace virtio, otherwise mptcp is bypassed
    "-nic user,model=e1000"
    #"-net nic,netdev=user.0,model=virtio"
    #"-netdev user,id=user.0\${QEMU_NET_OPTS:+,$QEMU_NET_OPTS}"
  ];
}
```

```nix
# ./minimal.nix

{pkgs, lib, ...}:
{
  # Allow ssh
  services.openssh.enable = true;

  # Setup ssh key for root
  users.mutableUsers = false;
  users.extraUsers.root.password = "root";
  users.extraUsers.root.openssh.authorizedKeys.keyFiles = [
    ~/.ssh/id_ecdsa.pub
  ];

  #programs.zsh.enable = true;
  #users.defaultUserShell = "/var/run/current-system/sw/bin/zsh";

  # Disable X libs as this is a headless server
  environment.noXlibs = lib.mkDefault true;

  environment.systemPackages = [ pkgs.rxvt_unicode.terminfo ];

  # Define keymap for Qemu
  i18n = {
    consoleFont = "lat9w-16";
    consoleKeyMap = "be-latin1";
    defaultLocale = "en_US.UTF-8";
  };
}
```

```sh
nix-build ../nixpkgs/nixos -A vm -Q -I nixos-config=$PWD/mptcp.nix --show-trace
```

The issue is most probably with the `virtualisation.qemu.networkingOptions` where we need a proper interface emulation for mptcp to kick in.
If you manage to get this working, we would at least get some confidence that everything is working.

At the moment, I can affirm that your PR builds a working linux kernel :-).
