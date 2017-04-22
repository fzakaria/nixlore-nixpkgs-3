From: "res0nat0r" <res0nat0r@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: X server not listening even with xserver.enableTCP
Date: Sat, 22 Apr 2017 20:06:44 +0000
Message-ID: <25125@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/25125
X-GitHub-Login: res0nat0r
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

X is not listening via TCP even when setting `services.xserver.enableTCP = true`

### Steps to reproduce

* Set `services.xserver.enableTCP = true` in `/etc/nixos/configuration.nix`

* See that X is still setting `-nolisten tcp` via `ps`:
```bash
root       872   851  0 19:53 tty7     00:00:00 /nix/store/hy0k0x1jmwk98cniwv4nq7vsb9791x2f-xorg-server-1.19.3/bin/X -listen tcp -config /nix/store/wxxrcqpv341dz3cj18jn6m98jgpd7gxa-xserver.conf -xkbdir /nix/store/1s3a5kfbl1ppj47rh91191vbknyr0rgq-xkeyboard-config-2.20/etc/X11/xkb -verbose 3 -logfile /dev/null -terminate -logfile /var/log/X.0.log :0 -seat seat0 -auth /run/root/:0 -nolisten tcp vt7 -novtswitch
```
```bash
$ sudo netstat -tlpn| grep X
```
## Technical details

* System: (NixOS: `nixos-version`, Ubuntu/Fedora: `lsb_release -a`, ...)
```bash
$ nixos-version
17.09pre105622.f0fac3b578 (Hummingbird)
```
* Nix version: (run `nix-env --version`)
```bash
$ nix-env --version
nix-env (Nix) 1.11.8
```
* Nixpkgs version: (run `nix-instantiate --eval '<nixpkgs>' -A lib.nixpkgsVersion`)
```bash
$ nix-instantiate --eval '<nixpkgs>' -A lib.nixpkgsVersion
"17.09pre105622.f0fac3b578"
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/25125
