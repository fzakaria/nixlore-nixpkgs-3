From: "erictapen" <erictapen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-26.11] postfix-tlspol: 1.16.0 -> 1.17.1
Date: Sun, 27 Dec 2026 11:49:23 +0000
Message-ID: <607608.c8119592018@nixpkgs.nixlore.dev>
In-Reply-To: <607608@nixpkgs.nixlore.dev>
References: <607608@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/607608#issuecomment-8119592018
X-GitHub-Login: erictapen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This doesn't build:

```
postfix-tlspol> building '/nix/store/symvf6009kdj2dg5h6kgr1z5wh94vbdy-postfix-tlspol-1.17.1.drv'
postfix-tlspol> Running phase: unpackPhase
postfix-tlspol> unpacking source archive /nix/store/rvvd15si50g20z0y5ixlfsg15kj2axgg-source
postfix-tlspol> source root is source
postfix-tlspol> Running phase: patchPhase
postfix-tlspol> Running phase: updateAutotoolsGnuConfigScriptsPhase
postfix-tlspol> Running phase: configurePhase
postfix-tlspol> Running phase: buildPhase
postfix-tlspol> Building subPackage .
postfix-tlspol> go: go.mod requires go >= 1.27.5 (running go 1.27.4; GOTOOLCHAIN=local)
```

I'll open a revert.
