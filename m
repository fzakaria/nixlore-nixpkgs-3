From: "das-g" <das-g@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] qgis: 2.18.28 -> 3.4.5
Date: Sat, 02 Mar 2019 12:10:23 +0000
Message-ID: <56486.c468914989@nixpkgs.nixlore.dev>
In-Reply-To: <56486@nixpkgs.nixlore.dev>
References: <56486@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/56486#issuecomment-468914989
X-GitHub-Login: das-g
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If I check out branch `release-18.09` of `github.com/NixOS/nixpkgs` (80754f5cfd69d0caf8cff6795d3ce6d99479abde), I can run QGIS without installing it system-wide or into a user profile with
```bash
nix run -f /path/to/nixpkgs qgis -c qgis
```
If I check out branch `add_qgis_3` of `github.com/NixOS/lsix` (6c8b10e1c750a2c95a30361789ca9884f5a28e10), this results in the following error message:
```
Warning: Could not find the Qt platform plugin "xcb" in ""
Fatal: This application failed to start because no Qt platform plugin could be initialized. Reinstalling the application may fix this problem.

QGIS died on signal -1Aborted

```
If I install QGIS 3, e.g. with
```bash
nix-env -i /nix/store/5dgl07kvbvm1s5n07dxsv6ccjfhx95q0-qgis-3.4.5
```
then I can start it.

(As far as I remember, I already got the same error message with the branch from the older, now abandoned and closed PR #38022.)

Is this expected?

Output of `nix-shell -p nix-info --run "nix-info -m"`
- system: `"x86_64-linux"`
 - host os: `Linux 4.14.102, NixOS, 18.09.2252.8ee1cdde220 (Jellyfish)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.1.3`
 - channels(root): `"nixos-18.09.2275.060bcd6df50"`
 - channels(das-g): `""`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
