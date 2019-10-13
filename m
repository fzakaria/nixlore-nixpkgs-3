From: "asymmetric" <asymmetric@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Switching to 19.09 produces unpredictable interface names
Date: Sun, 13 Oct 2019 12:52:33 +0000
Message-ID: <71082@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/71082
X-GitHub-Login: asymmetric
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
I recently switched from `nixos-19.03` to `nixos-19.09`, and my wireless network interface got renamed from `wlp3s0` to `wlan0`.

Wireless networking via `iwctl` stopped working after the switch.

Notice I didn't reboot, don't know if this would've helped things. Instead I reverted back to 19.03.  

**To Reproduce**
Steps to reproduce the behavior:

0. `ip l`
1. `nix-channel --remove nixos`
2. `nix-channel --add https://nixos.org/channels/nixos-19.09 nixos`
3. `nixos-rebuild --upgrade test`
4. `ip l`

**Expected behavior**
The interface retains its predictable name.

**Screenshots**
If applicable, add screenshots to help explain your problem.

**Additional context**
Add any other context about the problem here.

**Metadata**
```
[root@foobar:/home/asymmetric/code/nixpkgs]# nix run nixpkgs.nix-info -c nix-info -m
 - system: `"x86_64-linux"`
 - host os: `Linux 4.19.78, NixOS, 19.03.173592.e758436f986 (Koi)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.2.2`
 - channels(root): `"nixos-19.03.173592.e758436f986, nixos-hardware"`
 - channels(asymmetric): `"home-manager-19.03"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute:
# a list of nixos modules affected by the problem
module:
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/71082
