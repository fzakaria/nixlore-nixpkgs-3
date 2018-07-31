From: "pradermecker" <pradermecker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Eclipse-sdk-47 download is failing in the stable 18.03 channel
Date: Tue, 31 Jul 2018 14:00:22 +0000
Message-ID: <44262@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/44262
X-GitHub-Login: pradermecker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description
Using the stable channel, the download of `eclipse-sdk-47` is failing with:
```
these derivations will be built:
  /nix/store/3py57gx1sd2q0ag6irmh6di39kjj0ckd-source.drv
  /nix/store/c2ghnyc882cnw9q68blfd3dp02l5nh92-eclipse-plugin-jdt-4.7.2.drv
  /nix/store/lizllnmsp4iyja2ic5zs25blsnbspf8x-eclipse-plugins.drv
  /nix/store/7cln97b7r1xmwbqzhg7rqsp0d97i4hpw-eclipse-sdk-with-plugins-4.7.2.drv
  /nix/store/x8ajzwc8vwv60gghdyha780j4l002bx8-system-path.drv
  /nix/store/s719hjy9ysrxkpkd9xp8y9k6g8ppm87i-dbus-1.drv
  /nix/store/4a8lc27ws7bcl5avsw7vnd3ibaa6r0ac-unit-dbus.service.drv
  /nix/store/4a1v8c30l1kjd4nsp18am82pp3b8wjf4-user-units.drv
  /nix/store/78r5gi86kf2kys482144vicky4fc984a-unit-systemd-fsck-.service.drv
  /nix/store/qrzgi37y5rahkdfv77052amqbhhd094b-unit-polkit.service.drv
  /nix/store/szmpngln43lpx0z85ffsm4mjlkaj33zd-system-units.drv
  /nix/store/815vc1nvdl7p7a3dir4b0ffmchlaa8h3-etc.drv
  /nix/store/yy3bczrsqqrpaq2zifc6lh91b9kvvwac-nixos-system-nixos-18.03.132847.aec217852f2.drv
building '/nix/store/3py57gx1sd2q0ag6irmh6di39kjj0ckd-source.drv'...

trying https://www.eclipse.org/downloads/download.php?r=1&nf=1&file=/eclipse/downloads/drops4/R-4.7.2-201711300510/org.eclipse.jdt-4.7.2.zip
  % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
                                 Dload  Upload   Total   Spent    Left  Speed
  0     0    0     0    0     0      0      0 --:--:-- --:--:-- --:--:--     0
  0     0    0     0    0     0      0      0 --:--:--  0:00:01 --:--:--     0
curl: (22) The requested URL returned error: 404 Not Found
```

### Steps to reproduce
Using the current stable branch, add this to your `/etc/nix/configuration.nix` file:
```
environment.systemPackages = with pkgs; [
    (eclipses.eclipseWithPlugins {
       eclipse = eclipses.eclipse-sdk-47;
       jvmArgs = [ "-javaagent:${pkgs.lombok.out}/share/java/lombok.jar" ];
       plugins = with eclipses.plugins; [ jdt yedit testng ];
    })
]
```

## Technical details
I would guess this is happening because in https://github.com/NixOS/nixpkgs-channels/blob/nixos-18.03/pkgs/applications/editors/eclipse/default.nix#L1 we are still pointing to `eclipse-sdk-4.7.2` which has been deprecated by `eclipse-sdk-4.7.3`

Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the
results:
```
 - system: `"x86_64-linux"`
 - host os: `Linux 4.14.54, NixOS, 18.03.132847.aec217852f2 (Impala)`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.0.4`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos/nixpkgs`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/44262
