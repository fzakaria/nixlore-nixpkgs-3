From: "emmanuelrosa" <emmanuelrosa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: electrum: No matching distribution found for qdarkstyle<2.7
Date: Thu, 20 Feb 2020 10:24:54 +0000
Message-ID: <80621@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/80621
X-GitHub-Login: emmanuelrosa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**

The recent commit 11641a16fab102deec2853ba42b36d4b527838f4 causes electrum to fail to build with the error: **No matching distribution found for qdarkstyle<2.7**

**To Reproduce**
Steps to reproduce the behavior:
1. Clone nixpkgs and checkout commit 11641a16fab102deec2853ba42b36d4b527838f4
2. Run `nix build -f default electrum`

**Expected behavior**
The build should complete successfully.

**Additional context**
```
$ nix build -f default.nix electrum
builder for '/nix/store/jrqjw6mh842p7gqg0yjrq48jsprngvip-electrum-3.3.8.drv' failed with exit code 1; last 10 log lines:
  Executing pipInstallPhase
  /build/Electrum-3.3.8/dist /build/Electrum-3.3.8
  Processing ./Electrum-3.3.8-py3-none-any.whl
  Requirement already satisfied: aiohttp-socks in /nix/store/qwl80wx0kmzw83gmlddyvlk7bmv6gnqq-python3.7-aiohttp-socks-0.3.4/lib/python3.7/site-packages (from Electrum==3.3.8) (0.3.4)
  Requirement already satisfied: aiorpcx<0.19,>=0.18 in /nix/store/dbwjj8bzylb3wvzmnkl13lpc7p8ac56n-python3.7-aiorpcx-0.18.4/lib/python3.7/site-packages (from Electrum==3.3.8) (0.18.4)
  Requirement already satisfied: qrcode in /nix/store/xa53j0hshkn76qgmhyfwixfcbjxl2gnm-python3.7-qrcode-6.1/lib/python3.7/site-packages (from Electrum==3.3.8) (6.1)
  Requirement already satisfied: aiohttp>=3.3.0 in /nix/store/pgz0gs6fjkjzm1mys2237aisa2h0789q-python3.7-aiohttp-3.6.2/lib/python3.7/site-packages (from Electrum==3.3.8) (3.6.2)
  Requirement already satisfied: dnspython in /nix/store/9qz14akajg9pr722qvfqq3jfl5ahvkb5-python3.7-dnspython-1.16.0/lib/python3.7/site-packages (from Electrum==3.3.8) (1.16.0)
  ERROR: Could not find a version that satisfies the requirement qdarkstyle<2.7 (from Electrum==3.3.8) (from versions: none)
  ERROR: No matching distribution found for qdarkstyle<2.7 (from Electrum==3.3.8)
[0 built (1 failed)]
error: build of '/nix/store/jrqjw6mh842p7gqg0yjrq48jsprngvip-electrum-3.3.8.drv' failed
```
**Metadata**
 - system: `"x86_64-linux"`
 - host os: `Linux 5.5.4, NixOS, 20.09.git.1619ec97685 (Nightingale)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3.2`
 - channels(root): I DON'T USE channels
 - nixpkgs: `/home/emmanuel/projects/nixpkgs`

Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute: pkgs.electrum
# a list of nixos modules affected by the problem
module:
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/80621
