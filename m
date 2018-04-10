From: "andrewchambers" <andrewchambers@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Container private networking not working when hardened profile is enabled
Date: Tue, 10 Apr 2018 14:07:50 +0000
Message-ID: <38676.c380111895@nixpkgs.nixlore.dev>
In-Reply-To: <38676@nixpkgs.nixlore.dev>
References: <38676@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/38676#issuecomment-380111895
X-GitHub-Login: andrewchambers
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Whole config below :

Only things that look interesting to me are virtualbox and perhaps the rkt service.
```
# Help is available in the configuration.nix(5) man page
# and in the NixOS manual (accessible by running ‘nixos-help’).

{ config, pkgs, ... }:
let
    acpkgs = (import (pkgs.fetchFromGitHub {
       owner = "andrewchambers";
       repo = "acpkgs";
       rev = "12dc2f7787249de3e0a5cab6dc74f50ce168ceb1";
       sha256 = "07g7mknbgg1gdv8bg1jjsi5gw8zzi1dq9jzwrgpqmzg3qmddczbj";
     })) {pkgs = pkgs;};
    hashedPassword = import ./password.nix;
    systemBackup = pkgs.writeScriptBin "systembackup.sh" ''
        #! /bin/sh

        set -e
        set -u

        if test -e /rootsnap
        then
            echo "removing snapshot, it already existed."
            btrfs subvolume delete /rootsnap
        fi

        btrfs subvolume snapshot -r / /rootsnap > /dev/null

        export RESTIC_PASSWORD_FILE=/root/backups_password
        export RESTIC_REPOSITORY=sftp://backups@acha.ninja//backups/restic

        restic backup --quiet --exclude /rootsnap/home/ac/Downloads --exclude /rootsnap/home/ac/.cache /rootsnap/etc/nixos/ /rootsnap/home/
        ssh backups@acha.ninja sync

        btrfs subvolume delete /rootsnap > /dev/null
    '';
in
    {
        imports =
        [ # Include the results of the hardware scan.
          ./hardware-configuration.nix
          <nixpkgs/nixos/modules/profiles/hardened.nix>
        ];

        nix.allowedUsers = ["@wheel"];

        sound.enable = true;
        hardware.pulseaudio.enable = true;
        hardware.pulseaudio.systemWide = true;

        boot.supportedFilesystems = [ "btrfs" "ext4" ];
        boot.loader.systemd-boot.enable = true;
        boot.loader.efi.canTouchEfiVariables = true;
        boot.initrd.kernelModules = [ "dm-snapshot" ];
        boot.initrd.luks.devices = [
            {
                name = "root";
                device = "/dev/disk/by-uuid/658af668-4628-46e8-842a-cef4b31d55a1";
                preLVM = true;
            }
        ];
        boot.cleanTmpDir = true;
        boot.tmpOnTmpfs = true;

        nixpkgs.config.allowUnfree = true;

        networking.hostName = "black";

        networking.defaultMailServer = {
            directDelivery = true;
            hostName = "smtp.mailgun.org";
            domain = "home.acha.ninja";
            authUser = "XXX";
            authPass = "XXX";
            root = "andrewchamberss@gmail.com";
            useTLS = true;
            useSTARTTLS = true;
        };

        time.timeZone = "NZ";

        environment.systemPackages = with pkgs; [
            acpkgs.fifolog
            acpkgs.google-cloud-sdk
            acpkgs.kvdb
            acpkgs.qlite

            alsaUtils
            terraform_0_11-full
            systemBackup
            archivemount
            sshfs
            bup
            clang
            curl
            daemontools
            dep
            lsof
            direnv
            erlang
            firefox
            gcc
            git
            gnupg
            go
            jq
            jo
            nixops
            minikube
            mkpasswd
            nix-prefetch-git
            ntfs3g
            pinta
            python2
            python3
            restic
            rzip
            sublime3
            transmission
            unzip
            vim
            virtmanager
            vlc
            vscode
            wget
            xclip
            xdotool
            pass
            virtualbox
        ];

        services.openssh.enable = true;
        services.openssh.passwordAuthentication = false;

        services.xserver.enable = true;
        services.xserver.windowManager.i3.enable = true;

        services.cron.mailto = "root";
        services.cron.systemCronJobs = [
            "0 0,12 * * * root ${systemBackup}/bin/systembackup.sh"
        ];

        services.ipfs.enable = true;
        services.ipfs.gatewayAddress = "/ip4/127.0.0.1/tcp/3544";

        virtualisation.virtualbox.host.enable = true;
        virtualisation.rkt.enable = true;

        users.mutableUsers = false;
        users.extraUsers.ac = {
            isNormalUser = true;
            home = "/home/ac";
            description = "Andrew Chambers";
            extraGroups = [ "wheel" "libvirtd" "audio" ];
            hashedPassword = hashedPassword;
        };

        # This value determines the NixOS release with which your system is to be
        # compatible, in order to avoid breaking some software such as database
        # servers. You should change this only after NixOS release notes say you
        # should.
        system.stateVersion = "18.03"; # Did you read the comment?
    }

```
