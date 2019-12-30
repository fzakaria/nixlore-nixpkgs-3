From: "pbogdan" <pbogdan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [19.09] piper version incompatible with libratbag
Date: Mon, 30 Dec 2019 13:14:56 +0000
Message-ID: <76695@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/76695
X-GitHub-Login: pbogdan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**

Supported devices do not show up in piper's GUI.

**To Reproduce**

Steps to reproduce the behavior:
1. Enable `ratbagd` service - `services.ratbagd.enable = true;`
2. Connect a supported device
3. Run `piper`

**Expected behavior**

The device shows up in piper GUI.

**Screenshots**

N/A

**Additional context**

Running compatible version of piper fixes the issue:

```
$ nix-shell -p "piper.overrideAttrs(_: { src = fetchTarball "https://github.com/libratbag/piper/archive/0.2.904.tar.gz"; })" --run piper
```

19.09 currently ships with piper 0.2.903.

**Metadata**
Please run `nix run nixpkgs.nix-info -c nix-info -m` and paste the result.

```
 - system: `"x86_64-linux"`
 - host os: `Linux 5.4.6, NixOS, 19.09.1690.0d9055a2ac2 (Loris)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3`
 - channels(root): `"nixos-19.09.1690.0d9055a2ac2"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute: piper
# a list of nixos modules affected by the problem
module: services.ratbagd
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/76695
