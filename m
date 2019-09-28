From: "gloaming" <gloaming@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: X11 fails intermittently with linux 5.3
Date: Sat, 28 Sep 2019 15:49:32 +0000
Message-ID: <69862@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/69862
X-GitHub-Login: gloaming
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
With recent versions of `nixos-unstable`, X11 fails to launch correctly most of the time, but not always. When it fails, the screen goes black at the normal point during boot, and then a second or so later is goes back to text mode.

 I bisected it to 921071da08d673f34b3dcfcd6129cb2c95f54a3b, which updates `linuxPackages_latest` to 5.3.


`systemctl status` does not report any problem with `display-manager.service`.
Log entries for a boot and shutdown cycle where it failed look like this:
```
$ journalctl --unit display-manager.service
-- Reboot --
Sep 28 13:11:13 samwise systemd[1]: Starting X11 Server...
Sep 28 13:11:13 samwise systemd[1]: Started X11 Server.
Sep 28 13:11:13 samwise sddm[1009]: Initializing...
Sep 28 13:11:13 samwise sddm[1009]: Starting...
Sep 28 13:11:13 samwise sddm[1009]: Logind interface found
```
(No further entries until shutdown)
```
Sep 28 13:36:54 samwise sddm[1009]: Signal received: SIGTERM
Sep 28 13:36:54 samwise systemd[1]: Stopping X11 Server...
Sep 28 13:36:54 samwise systemd[1]: display-manager.service: Succeeded.
Sep 28 13:36:54 samwise systemd[1]: Stopped X11 Server.
-- Reboot --
```

Relevant lines from `configuration.nix`:
```nix
{
  boot.loader.systemd-boot.enable = true;
  boot.loader.systemd-boot.consoleMode = "max";
  boot.loader.efi.canTouchEfiVariables = true;

  boot.kernelPackages = pkgs.linuxPackages_latest;
  boot.kernelParams = [ "i915.fastboot=1" ];
  systemd.services.systemd-udev-settle.enable = false;
  systemd.services.systemd-user-sessions.enable = false;

  hardware.bluetooth.enable = true;
  networking.wireless.enable = true;

  services.xserver.enable = true;
  services.xserver.layout = "gb";

  services.xserver.displayManager.sddm.enable = true;
  services.xserver.displayManager.sddm.autoLogin.enable = true;
  services.xserver.displayManager.sddm.autoLogin.user = "craig";
  services.xserver.displayManager.sddm.autoNumlock = true;
  services.xserver.desktopManager.plasma5.enable = true;

  hardware.opengl.enable = true;
  services.xserver.videoDrivers = [ "modesetting" ];
}
```

**Metadata**
```
 - system: `"x86_64-linux"`
 - host os: `Linux 5.3.0, NixOS, 20.03.git.921071d (Markhor)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3`
 - channels(craig): `""`
 - channels(root): `"nixos-19.09pre192418.e19054ab3cd"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute: linux
# a list of nixos modules affected by the problem
module:
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/69862
