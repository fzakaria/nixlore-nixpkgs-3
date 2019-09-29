From: "hedning" <hedning@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] gnomeExtensions.drop-down-terminal: init at v24
Date: Sun, 29 Sep 2019 16:16:54 +0000
Message-ID: <69834.c536317152@nixpkgs.nixlore.dev>
In-Reply-To: <69834@nixpkgs.nixlore.dev>
References: <69834@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/69834#issuecomment-536317152
X-GitHub-Login: hedning
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Right, you basically need to run things and see if they work. For regular programs that's usually as simple as `result/bin/program`.

In the case of gnome-shell extensions we need to run gnome-shell and activate the extension. Doing this in your current gnome-shell can be a bit annoying. To solve that there's two options:
- run a virtual machine
- run a nested gnome-shell session

Building a virtual machine can be very useful in general. Put something like into  `vm.nix` in your nixpkgs repo:
```nix
{ pkgs, config, ... }:
{
  environment.systemPackages = with pkgs; [
    gnomeExtensions.drop-down-terminal
  ];

  services.openssh.enable = true;
  boot.cleanTmpDir = true;

  services.xserver = {
    enable = true;

    desktopManager = {
      gnome3.enable = true;
      gnome3.debug = true;
    };

    displayManager = {
      gdm.enable = true;
      gdm.debug = true;
    };
  };

  users.users.foo = {
    isNormalUser = true;
    uid = 1000;
    password = "foobar";
    extraGroups = [ "wheel" "networkmanager" ];
    openssh.authorizedKeys.keys = [
      # put your machines public key here to get ssh access
    ];
  };

  system.stateVersion = "16.09";
}
```
And then build and run the VM like this for instance:
```bash
nixos-rebuild build-vm -I nixpkgs=./. -I nixos-config=./vm.nix
QEMU_NET_OPTS="hostfwd=tcp::2222-:22" ./result/bin/run-*-vm -m 2500
```

Then you can log in and activate the extension with gnome-tweaks.

Now that takes a while. I use this script through emacs ([session.sh](https://github.com/paperwm/gnome-shell-mode/blob/master/local/gnome-shell-mode/session.sh)) to easily launch nested gnome-shells to test and develop extensions. For that something like this should work:
```bash
nix build -f. gnomeExtensions.drop-down-terminal
session.sh wayland result/share/gnome-shell/extensions/drop-down-terminal@gs-extensions.zzrough.org/ drop-down-terminal@gs-extensions.zzrough.org
```
