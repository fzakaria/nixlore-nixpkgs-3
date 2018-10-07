From: "pvgoran" <pvgoran@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Tunnel device forwarding (-w) broken in openssh 7.7p1, major issue for NixOps
Date: Sun, 07 Oct 2018 18:19:12 +0000
Message-ID: <48016@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/48016
X-GitHub-Login: pvgoran
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

In openssh 7.7p1 (which is currently a part of 18.09), the tunnel device forwarding feature is broken:

```
> ssh -i /root/.ssh/id_charon_vpn -x -o StrictHostKeyChecking=no -o PermitLocalCommand=yes -o ServerAliveInterval=20 -w any:any webserver-unencrypted -p 22
Tunnel device open failed.
Could not request tunnel forwarding.
```

The above command is a shortened version of what NixOps does to establish encrypted connections between machines in the network. So, after I upgraded to 18.09, all encrypted connections stopped working.

There is an upstream bug: https://bugzilla.mindrot.org/show_bug.cgi?id=2855

It's fixed by https://github.com/openssh/openssh-portable/commit/b81b2d120e9c8a83489e241620843687758925ad (which is a part of the V_7_7 branch), so probably this can be fixed in nixpkgs by switching the package source to the latest commit of the V_7_7 branch.

Alternatively, openssh can be upgraded to 8.8p1, which doesn't have this bug, or downgraded to 7.6p1.

### Steps to reproduce

Create a network in NixOps, use `deployment.encryptedLinksTo` to connect machines, see it fails.

Or just ssh somewhere where tunneling is enabled with the `-w` option, using `root` on both ends:

```
sudo ssh -w any:any root@somehost
```

## Technical details

Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the
results.

 - system: `"x86_64-linux"`
 - host os: `Linux 4.14.74, NixOS, 18.09.783.299814b385d (Jellyfish)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.1.1`
 - channels(paul): `""`
 - channels(root): `"nixos-18.09.783.299814b385d, nixos-unstable-19.03pre154487.0a7e258012b"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/48016
