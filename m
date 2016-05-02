From: "NotaseCretagen" <NotaseCretagen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linux-testing: 4.6-rc5 -> 4.6-rc6
Date: Mon, 02 May 2016 18:16:49 +0000
Message-ID: <15149.c216316371@nixpkgs.nixlore.dev>
In-Reply-To: <15149@nixpkgs.nixlore.dev>
References: <15149@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/15149#issuecomment-216316371
X-GitHub-Login: NotaseCretagen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks! (that compiled(EDIT: the kernel) successfully)

Sadly, latest `VirtualBox-GuestAdditions` seems to be `5.0.14` (used latest nixpkgs git 0d5ff13701010f6bd11adb9c8f6201d0524dd402 ) which will fail to compile with `4.6_rc6`
There's `5.0.20` on gentoo already, but I wonder if this needs to be specified somewhere in the git master branch of the repo or if I have to just do something in my `configuration.nix` in order to get the `5.0.20` version, if this `time nix-env -qaP '*'|grep -i guestaddi` returns this, currently:

```
$ time nix-env -qaP '*'|grep -i guestaddi
nixos.linuxPackages_3_10.virtualboxGuestAdditions                     VirtualBox-GuestAdditions-5.0.14-3.10.101
nixos.linuxPackages_3_12.virtualboxGuestAdditions                     VirtualBox-GuestAdditions-5.0.14-3.12.57
nixos.linuxPackages_chromiumos_3_14.virtualboxGuestAdditions          VirtualBox-GuestAdditions-5.0.14-3.14.0
nixos.linuxPackages_grsec_server_3_14.virtualboxGuestAdditions        VirtualBox-GuestAdditions-5.0.14-3.14.51
nixos.linuxPackages_grsec_desktop_3_14.virtualboxGuestAdditions       VirtualBox-GuestAdditions-5.0.14-3.14.51
nixos.linuxPackages_grsec_server_xen_3_14.virtualboxGuestAdditions    VirtualBox-GuestAdditions-5.0.14-3.14.51
nixos.linuxPackages_3_14.virtualboxGuestAdditions                     VirtualBox-GuestAdditions-5.0.14-3.14.65
nixos.linuxPackages_chromiumos_latest.virtualboxGuestAdditions        VirtualBox-GuestAdditions-5.0.14-3.18.0
nixos.linuxPackages_chromiumos_3_18.virtualboxGuestAdditions          VirtualBox-GuestAdditions-5.0.14-3.18.0
nixos.linuxPackages_3_18.virtualboxGuestAdditions                     VirtualBox-GuestAdditions-5.0.14-3.18.29
nixos.linuxPackages_4_1.virtualboxGuestAdditions                      VirtualBox-GuestAdditions-5.0.14-4.1.20
nixos.linuxPackages_grsec_desktop_4_1.virtualboxGuestAdditions        VirtualBox-GuestAdditions-5.0.14-4.1.7
nixos.linuxPackages_grsec_server_xen_4_1.virtualboxGuestAdditions     VirtualBox-GuestAdditions-5.0.14-4.1.7
nixos.linuxPackages_grsec_server_4_1.virtualboxGuestAdditions         VirtualBox-GuestAdditions-5.0.14-4.1.7
nixos.linuxPackages_4_3.virtualboxGuestAdditions                      VirtualBox-GuestAdditions-5.0.14-4.3.6
nixos.linuxPackages_grsec_server_latest.virtualboxGuestAdditions      VirtualBox-GuestAdditions-5.0.14-4.4.5
nixos.linuxPackages_grsec_server_xen_4_4.virtualboxGuestAdditions     VirtualBox-GuestAdditions-5.0.14-4.4.5
nixos.linuxPackages_grsec_desktop_latest.virtualboxGuestAdditions     VirtualBox-GuestAdditions-5.0.14-4.4.5
nixos.linuxPackages_grsec_desktop_4_4.virtualboxGuestAdditions        VirtualBox-GuestAdditions-5.0.14-4.4.5
nixos.linuxPackages_grsec_server_xen_latest.virtualboxGuestAdditions  VirtualBox-GuestAdditions-5.0.14-4.4.5
nixos.linuxPackages_grsec_server_4_4.virtualboxGuestAdditions         VirtualBox-GuestAdditions-5.0.14-4.4.5
nixos.linuxPackages.virtualboxGuestAdditions                          VirtualBox-GuestAdditions-5.0.14-4.4.6
nixos.linuxPackages_4_5.virtualboxGuestAdditions                      VirtualBox-GuestAdditions-5.0.14-4.5
nixos.linuxPackages_latest_xen_dom0.virtualboxGuestAdditions          VirtualBox-GuestAdditions-5.0.14-4.5
nixos.linuxPackages_testing.virtualboxGuestAdditions                  VirtualBox-GuestAdditions-5.0.14-4.5-rc7

real    0m7.756s
user    0m6.609s
sys 0m1.186s
```

It's probably the latter(aka I've to specify the version in my config), since it would be quite odd that only the `5.0.14` version would be available and no other previous versions. But then the question is, how do I know which other versions would be available? (this is probably not the place to ask though, but it seems(?) related)
