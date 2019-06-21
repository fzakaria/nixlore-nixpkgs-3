From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: buildbot: hash mismatch
Date: Fri, 21 Jun 2019 11:32:41 +0000
Message-ID: <63611@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/63611
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

It seems like some of the buildbot python modules were updated silently, without a change in the version number.

```
hash mismatch in fixed-output derivation '/nix/store/klp31bajf9ngfg6clxprpcnva98lyg62-buildbot-console-view-2.3.1.tar.gz':
  wanted: sha256:1yh8xij3wizz0f88chjpdijm7i35ql87g84ph3f76sqyr6aj6ckw
  got:    sha256:1y523hadw3398jwfpmi2f4g0s6dp9y191qzycrsbvbj147dp0qra

hash mismatch in fixed-output derivation '/nix/store/053sp3s749ldnl37g9xgyw5v3hp94vkc-buildbot-wsgi-dashboards-2.3.1.tar.gz':
  wanted: sha256:13lr7lzi9sv0s6xrfalq0dkcys6fp7hn0787rjhnz9gc7x83aqjv
  got:    sha256:1jhvq61x0bzh03nd2ac11swdjn0ndnx3ac7x9v3m3v0pgr08rc28

hash mismatch in fixed-output derivation '/nix/store/ikgybjqcys4csd5blmx90icpq52yd3x8-buildbot-waterfall-view-2.3.1.tar.gz':
  wanted: sha256:04iihy1s9r4n5jlk57pdjy3yvp6zym2iv2bgqjhw6fy0hff5j8ys
  got:    sha256:1prfr03igcmagydvxqhrh6k6wz16vk6fwgrm143jh3xmml6f16ll
```

and possibly more

### Steps to reproduce

`nix-shell -p python3.pkgs.buildbot-full`

## Technical details

Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the
results.

```
pbb@onyx ~> nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 5.1.11, NixOS, 19.09pre183392.83ba5afcc96 (Loris)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.2.2`
 - channels(root): `"nixos-19.09pre183392.83ba5afcc96, unstable"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/63611
