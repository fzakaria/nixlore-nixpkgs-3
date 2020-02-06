From: "roedals" <roedals@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Syntax error in startkde
Date: Thu, 06 Feb 2020 14:10:00 +0000
Message-ID: <79347@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/79347
X-GitHub-Login: roedals
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
There's a syntax error in /nix/store/1s1vh...-plasma-workspace-5.16.5/bin/startkde, on line 403.

**To Reproduce**
Steps to reproduce the behavior:
1. Log out
2. `journalctl -x | grep "syntax error"

**Expected behavior**
No syntax errors

**Screenshots**
```
Feb 06 14:38:27 jakob-acer-nixos xsession[1064]: /nix/store/1s1vhb8z1vppplb0x9ggvrc5in3pd5b6-plasma-workspace-5.16.5/bin/startkde: line 403: syntax error near unexpected toke `fi'
```

**Additional context**
* KDE Plasma 5.16 and SDDM
* The bug appears to be due to an outdated patch file /pkgs/desktops/plasma-5/plasma-workspace/plasma-workspace.patch

Relevant part of `/bin/startkde`:
```bash
if [ x"$wait_drkonqi"x = x"true"x ]; then
    # wait for remaining drkonqi instances with timeout (in seconds)
    wait_drkonqi_timeout=$(/nix/store/m67vi7a4vvak84wmy591dscgj3amg8x9-kconfig-5.61.0-bin/bin/kreadconfig5 --file startkderc --group WaitForDrKonqi --key Timeout --default 900)
    wait_drkonqi_counter=0
    while /nix/store/fj9j7b9339p0hfdngf9cmqzrvmwsbf1j-qttools-5.12.3-bin/bin/qdbus | /nix/store/71y5ddyz8vmsw9wgi3gzifcls53r60i9-gnugrep-3.3/bin/grep -q "^[^w]*org.kde.drkonqi" ; do
        sleep 5
        wait_drkonqi_counter=$((wait_drkonqi_counter+5))
        if [ "$wait_drkonqi_counter" -ge "$wait_drkonqi_timeout" ]; then
            # ask remaining drkonqis to die in a graceful way
            /nix/store/fj9j7b9339p0hfdngf9cmqzrvmwsbf1j-qttools-5.12.3-bin/bin/qdbus | /nix/store/71y5ddyz8vmsw9wgi3gzifcls53r60i9-gnugrep-3.3/bin/grep 'org.kde.drkonqi-' | while re    ad address ; do
                /nix/store/fj9j7b9339p0hfdngf9cmqzrvmwsbf1j-qttools-5.12.3-bin/bin/qdbus "$address" "/MainApplication" "quit"
        fi    # *** Missing done
    done
fi
```
**Metadata**
 - system: `"x86_64-linux"`
 - host os: `Linux 5.4.16, NixOS, 19.09.1993.d3d2de8b99b (Loris)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3.2`
 - channels(jakob): `"nixpkgs-20.03pre211462.0c960262d15"`
 - channels(root): `"nixos-19.09.1993.d3d2de8b99b"`
 - nixpkgs: `/home/jakob/.nix-defexpr/channels/nixpkgs`

Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute:
# a list of nixos modules affected by the problem
module:
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/79347
