From: "jluttine" <jluttine@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: NetworkManager fails to autoconnect on login
Date: Tue, 24 Sep 2019 17:07:43 +0000
Message-ID: <69368@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/69368
X-GitHub-Login: jluttine
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**

When I log into my desktop environment (i3), the network manager tries to connect to my home wlan but fails. If I then manually click to connect, it succeeds. For some reason it fails only when trying to connect automatically at the first login after a boot.

I've noticed that this happens on my home wlan that has a password but on some public wlans without passwords. I haven't tested other networks, but I'm guessing it fails on password-secured wlans but not on passwordless open wlans. This might be related to the gnome keyring (I assume the network manager is using that, but I'm not sure).

These might be useful lines from journalctl logs:
```
Sep 24 19:40:34 leevi kernel: IPv6: ADDRCONF(NETDEV_UP): wlp3s0: link is not ready
Sep 24 19:40:34 leevi dbus-daemon[7319]: [session uid=1000 pid=7317] Activating service name='org.freedesktop.secrets' requested by ':1.4' (uid=1000 pid=7377 comm="/nix/store/djflnag4w55jmiaz1fz2pqbjq51i3jlz-networ")
Sep 24 19:40:34 leevi dbus-daemon[7319]: [session uid=1000 pid=7317] Successfully activated service 'org.freedesktop.secrets'
Sep 24 19:40:34 leevi NetworkManager[1084]: <warn>  [1569343234.1288] device (wlp3s0): no secrets: No agents were available for this request.
Sep 24 19:40:34 leevi NetworkManager[1084]: <warn>  [1569343234.1295] device (wlp3s0): Activation: failed for connection 'Kotiloinen'
Sep 24 19:40:34 leevi kernel: IPv6: ADDRCONF(NETDEV_UP): wlp3s0: link is not ready
```
**To Reproduce**
Steps to reproduce the behavior:
1. Reboot
2. Log in to the desktop environment
3. Network manager tries to automatically connect to a familiar wlan and fails.

I'm not using any existing desktop manager. I'm using i3 with my own simple "desktop environment". FWIW, here's the how it's defined:
```
    systemd.user.targets.vaakko = {
      requires = [ "graphical-session.target" ];
      unitConfig = {
        RefuseManualStart = false;
        StopWhenUnneeded = false;
      };
    };

    services.xserver.enable = true;
    services.xserver.desktopManager.session = lib.singleton {
      manage = "desktop";
      name = "vaakko";
      bgSupport = false;
      start = ''
        ${pkgs.i3}/bin/i3 &
        waitPID=$!

        until ${pkgs.i3}/bin/i3-msg
        do
          echo "Waiting for i3 socket.."
        done

        systemctl --user start vaakko.target
      '';
    };
```
Any other information I should provide?

**Expected behavior**

Network manager should connect automatically and successfully to the wlan.

**Metadata**
```
$ nix run nixpkgs.nix-info -c nix-info -m
 - system: `"x86_64-linux"`
 - host os: `Linux 4.19.74, NixOS, 20.03.git.d484f2b (Markhor)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3`
 - nixpkgs: `/etc/nixpkgs`
```
Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute:
# a list of nixos modules affected by the problem
module: `networking.networkmanager`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/69368
