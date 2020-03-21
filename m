From: "mehlon" <mehlon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Tor Browser: add-ons disabled on start
Date: Sat, 21 Mar 2020 18:31:20 +0000
Message-ID: <83096@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/83096
X-GitHub-Login: mehlon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
In Tor Browser, all add-ons, including HTTPS Everywhere and NoScript are disabled when you start up the browser. 

**To Reproduce**
Steps to reproduce the behavior:
1. Ensure you have Tor Browser 9.0.6 (from 20.03 or unstable).
2. Right-click on the starting page. 
3. Observe that the "NoScript" option is missing.

**Expected behavior**
All add-ons should be enabled on startup.

**Additional context**
This appears to be a regression since 9.0.5 introduced in https://github.com/NixOS/nixpkgs/pull/82754

**Metadata**
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
 - system: `"x86_64-linux"`
 - host os: `Linux 5.4.24-gnu, NixOS, 20.03beta591.99a3d7a86fc (Markhor)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3.2`
 - channels(root): `"nixos-20.03beta695.b2935fbecea, u-20.09pre217526.9b3515eb95d"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute: nixos.tor-browser-bundle-bin
# a list of nixos modules affected by the problem
module:
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/83096
