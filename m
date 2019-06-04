From: "sjau" <sjau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: virt-manager: Error opening Spice console, SpiceClientGtk missing
Date: Tue, 04 Jun 2019 04:20:45 +0000
Message-ID: <62647@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/62647
X-GitHub-Login: sjau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

Running Nixos Unstable I "recently" got an error that virt-manager can't open display anymore for VMs. It pops up with the error:

`Error connecting to graphical console:
Error opening Spice console, SpiceClientGtk missing`

### Steps to reproduce

I have the following in my configuration.nix:

```
[...]
    # Enable libvirtd daemon
    virtualisation.libvirtd = {
        enable = true;
#        enableKVM = true;
        qemuPackage = pkgs.qemu_kvm;
    };
    services.spice-vdagentd.enable = true;
    # Make smartcard reader and label printer accessible to everyone, so they can be passed to the VM
    services.udev.extraRules = ''
        SUBSYSTEM=="usb", ATTR{idVendor}=="072f", ATTR{idProduct}=="90cc", GROUP="users", MODE="0777"
        SUBSYSTEM=="usb", ATTR{idVendor}=="04f9", ATTR{idProduct}=="2043", GROUP="users", MODE="0777"
        KERNEL=="zd*", SUBSYSTEM=="block", GROUP="users", MODE="0660"
    '';
[...]
        extraGroups = [ "networkmanager" "vboxusers" "wheel" "audio" "cdrom" "kvm" "libvirtd" "adbusers" "docker" ]; # wheel is for the sudo group
[...]
        spice
        spice-gtk
        win-spice
        [...]
        virt-viewer
        virtmanager
```

I open virt-manager, start a vm and try to connect to the screen in virt-manager. That's when I get the error. However virtviewer can still display it.

## Technical details

Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the
results.

 - system: `"x86_64-linux"`
 - host os: `Linux 5.1.6, NixOS, 19.09pre181346.b3dd39ca0e9 (Loris)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.2.2`
 - channels(hyper): `"nixos-19.09pre179853.bc9df0f6611"`
 - channels(root): `"nixos-19.09pre181346.b3dd39ca0e9"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/62647
