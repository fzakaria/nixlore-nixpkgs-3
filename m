From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: KDE / KOrganizer Dependencies Missing
Date: Fri, 13 Apr 2018 04:53:16 +0000
Message-ID: <38887@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/38887
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description
Kontact / KOrganizer / KDE-PIM, when installed, crashes upon use:
i.e. In KOrganizer, adding an event/task/journal, causes a crash. (see **Technical details**)

KOrganizer only works after installing everything from nixos.kdeApplications and nixos.kdeFrameworks
`nix-env -iA nixos.kdeApplications nixos.kdeFrameworks`

I attempted to compare Debian's dependency graph for KOrganizer and install the equivalently named  packages in NixOS, to no avail.

### Steps to reproduce
`nano /etc/nixos/configuration.nix`
Add korganizer to systemPackages, use Plasma5 as Desktop-Manager & SDDM as Display-Manager

`nixos-rebuild switch`
`korganizer`

Add new event, type Title, hit OK, crashes with output below

There is not a proper DrKonqi / KCrash report to associate with this, as neither system are considered dependencies of any other package, as far as I can tell, and must be installed manually.

## Technical details
TTY Output:
```
org.kde.pim.kidentitymanagement: IdentityManager: There was no default identity. Marking first one as default.
kf5.kservice.services: KServiceTypeTrader: serviceType "KOrganizer/Part" not found
org.kde.pim.kidentitymanagement: IdentityManager: There was no default identity. Marking first one as default.
org.kde.pim.incidenceeditor: free slot calculation: invalid range. range(  0 ) / mSlotResolutionSeconds( 900 ) =  0
terminate called after throwing an instance of 'Akonadi::PayloadException'
  what():  Akonadi::PayloadException: Wrong payload type (requested: sp(0)<QByteArray>; present: sp(2)<KCalCore::Incidence*>
org.kde.pim.akonadiserver: Protocol exception: Socket disconnected
```
`nix-shell -p nix-info --run "nix-info -m"` Results:
 - system: `"x86_64-linux"`
 - host os: `Linux 4.14.32, NixOS, 18.03.131802.4b4bbce199d (Impala)`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.0`
 - channels(shor): `""`
 - channels(root): `"nixos-18.03"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos/nixpkgs`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/38887
