From: "LisannaAtHome" <LisannaAtHome@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: buildEnv reports collisions for files not in pathsToLink
Date: Thu, 14 Dec 2017 21:22:10 +0000
Message-ID: <32683@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/32683
X-GitHub-Login: LisannaAtHome
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

If there are two derivations in buildEnv.paths that have a common path between them, buildEnv will report a collision regardless of if that path is part of pathsToLink.

I think the cause of this is that buildenv/builder.pl only calls isInPathsToLink *after* it calls checkCollision.

### Steps to reproduce

For example, if two derivations foo and bar have common files in /src, and you invoke buildEnv like so:
<pre>
buildEnv
  { name = "environment";
    paths = [foo bar];
    pathsToLink =
      [ "/bin"
        "/include"
        "/lib"
        "/lib64"
        "/share"
      ];
  }
</pre>

It will fail with a collision error.

### Workarounds

Set `ignoreCollisions = true;`

## Technical details

<pre>
 - system: `"x86_64-linux"`
 - host os: `Linux 4.9.61, NixOS, 17.09.git.15b79d9 (Hummingbird)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 1.11.15`
 - channels(root): `"unstable-18.03pre121925.3eccd0b11d1, nixos-17.09.2281.b4a0c011e81"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos/nixpkgs`
</pre>

---
GitHub: https://github.com/NixOS/nixpkgs/issues/32683
