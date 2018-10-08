From: "fooblahblah" <fooblahblah@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Slack 3.2.1 fails with "error while loading shared libraries: libgtk-x11-2.0.so.0: cannot open shared object file: No such file or directory"
Date: Mon, 08 Oct 2018 15:43:50 +0000
Message-ID: <48057@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/48057
X-GitHub-Login: fooblahblah
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description
I upgraded to NixOS 18.09 and have slack defined as a package. It's upgraded to 3.2.1, but fails with the error:
`/nix/store/vk69f66qzl6m3vjd9x977rr4267zymk1-slack-3.2.1/lib/slack/slack: error while loading shared libraries: libgtk-x11-2.0.so.0: cannot open shared object file: No such file or directory`

### Steps to reproduce
1. Install slack via configuration.nix.
1. Run slack

## Technical details
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the
results.
```
nix-shell -p nix-info --run "nix-info -m"
these paths will be fetched (0.00 MiB download, 0.00 MiB unpacked):
  /nix/store/qw3x8gfjpllamb3g39z8739ljjvzqgbx-nix-info
copying path '/nix/store/qw3x8gfjpllamb3g39z8739ljjvzqgbx-nix-info' from 'https://cache.nixos.org'...
 - system: `"x86_64-linux"`
 - host os: `Linux 4.18.12, NixOS, 18.09.797.617607e0437 (Jellyfish)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.1.1`
 - channels(root): `"nixos-18.09"`
 - channels(jsimpson): `"nixos-19.03pre153673.a70d3bab72d"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/jsimpson/channels/nixos/nixpkgs`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/48057
