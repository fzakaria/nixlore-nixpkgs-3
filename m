From: "DamienCassou" <DamienCassou@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Wrongly configured org.freedesktop.systemd1 service on user's dbus session with i3
Date: Sun, 10 May 2020 14:27:36 +0000
Message-ID: <87502@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/87502
X-GitHub-Login: DamienCassou
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**

The dbus service `org.freedesktop.systemd1` doesn't seem properly started when lightdm+i3 is used.

**To Reproduce**

```
$ busctl --user status org.freedesktop.systemd1
Failed to get credentials: No such device or address
```


**Expected behavior**
Doing the same within an lightdm+i3 session results in:

```
$ busctl --user status org.freedesktop.systemd1
PID=1899
PPID=1
[...]
```

**Notify maintainers**

/cc @ocharles @worldofpeace @modulistic @fpletz @globin 

**Metadata**
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.

 - system: `"x86_64-linux"`
 - host os: `Linux 5.4.35, NixOS, 20.09.git.855483fe5af (Nightingale)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3.4`
 - channels(root): `""`
 - nixpkgs: `/home/cassou/Documents/projects/nixos/system`


Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute:
# a list of nixos modules affected by the problem
module:
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/87502
