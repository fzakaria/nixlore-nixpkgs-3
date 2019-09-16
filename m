From: "mawis" <mawis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: GnuCash cannot connect to German banks since 2019-09-14
Date: Mon, 16 Sep 2019 07:42:25 +0000
Message-ID: <68880@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/68880
X-GitHub-Login: mawis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
PSD2 got active in Germany on 2019-09-14. Since then all banking software has to identify itself to the banking servers with a registration number. Without this the server of German banks reject the login.

To fix this, updates of the following software are required:
* gwenhywfar
* aqbanking at least version 5.8.1
* GnuCash at least version 3.7

See also https://bugs.debian.org/cgi-bin/bugreport.cgi?bug=934905 and https://wiki.gnucash.org/wiki/Release_Schedule

**Metadata**
 - system: `"x86_64-linux"`
 - host os: `Linux 5.2.13, NixOS, 19.09beta181.64e38f246ae (Loris)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3`
 - channels(root): `"nixos-19.09beta181.64e38f246ae, unstable-19.09pre192418.e19054ab3cd"`
 - channels(matthias): `"home-manager-19.03"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

Maintainer information:
```yaml
attribute:
- gwenhywfar
- aqbanking
- gnucash
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/68880
