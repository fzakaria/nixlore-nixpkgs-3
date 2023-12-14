From: "reinux" <reinux@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Redshift service doesn't quite work
Date: Thu, 14 Dec 2023 23:12:34 +0000
Message-ID: <38216.c1856914105@nixpkgs.nixlore.dev>
In-Reply-To: <38216@nixpkgs.nixlore.dev>
References: <38216@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/38216#issuecomment-1856914105
X-GitHub-Login: reinux
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It did start when I explicitly made the `systemctl --user start` call, though. `enable` gives me this warning:

```
rei@udon ~/nixos (master)> systemctl --user enable redshift
Created symlink /home/rei/.config/systemd/user/redshift.service → /nix/store/vpxpr9adbrjx76zlbi1srjh5r5kzbsb9-unit-redshift.service/redshift.service.
The unit files have no installation config (WantedBy=, RequiredBy=, UpheldBy=,
Also=, or Alias= settings in the [Install] section, and DefaultInstance= for
template units). This means they are not meant to be enabled or disabled using systemctl.
 
Possible reasons for having this kind of units are:
• A unit may be statically enabled by being symlinked from another unit's
  .wants/, .requires/, or .upholds/ directory.
• A unit's purpose may be to act as a helper for some other unit which has
  a requirement dependency on it.
• A unit may be started when needed via activation (socket, path, timer,
  D-Bus, udev, scripted systemctl call, ...).
• In case of template units, the unit is meant to be enabled with some
  instance name specified.```
