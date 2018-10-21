From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: virtualbox appliance: make /etc/nixos files mimic a fresh install
Date: Sun, 21 Oct 2018 01:14:00 +0000
Message-ID: <38429.c431630326@nixpkgs.nixlore.dev>
In-Reply-To: <38429@nixpkgs.nixlore.dev>
References: <38429@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/38429#issuecomment-431630326
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Here's an example configuration that I think might meet most user's needs:
```
{ config, pkgs, lib, ... }:

# This file is used to generate your NixOS system.

# After editing it, you can run:
# $ nixos-rebuild switch

# To try out the changes and
# $ nixos-rebuild fallback
# To go back to the old version.

# A few example configurations are provided below.
# Try them out by uncommenting those lines.

{
  # Base configuration for VirtualBox image.

  imports = [ <nixpkgs/nixos/modules/installer/virtualbox-demo.nix> ];


  # Let demo build as a trusted user.

  # nix.trustedUsers = [ "demo" ];


  # Mount a VirtualBox shared folder.
  # This is configurable in the VirtualBox menu at
  # Machine / Settings / Shared Folders.

  # fileSystems."/mnt" = {
  #   fsType = "vboxsf";
  #   device = "nameofdevicetomount";
  #   options = [ "rw" ];
  # };


  # By default, the NixOS VirtualBox demo image includes SDDM and Plasma.
  # If you prefer another desktop manager or display manager, you may want
  # to disable the default.

  # services.xserver.desktopManager.plasma5.enable = lib.mkForce false;
  # services.xserver.displayManager.sddm.enable = lib.mkForce false;


  # Enable GDM/GNOME by uncommenting above two lines and two lines below.

  # services.xserver.displayManager.gdm.enable = true;
  # services.xserver.desktopManager.gnome3.enable = true;


  # Set your time zone.

  # time.timeZone = "Europe/Amsterdam";


  # List packages installed in system profile. To search, run:
  # \$ nix search wget

  # environment.systemPackages = with pkgs; [
  #   wget vim
  # ];


  # Enable the OpenSSH daemon.

  # services.openssh.enable = true;

}
```
Contains some basic suggestions for what options to try.
