From: "fpletz" <fpletz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] iproute: remove broken fan patch
Date: Wed, 04 Jan 2017 21:14:15 +0000
Message-ID: <21561.c270488248@nixpkgs.nixlore.dev>
In-Reply-To: <21561@nixpkgs.nixlore.dev>
References: <21561@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/21561#issuecomment-270488248
X-GitHub-Login: fpletz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Just noticed that this breaks the nixpkgs evaluation (damn you, broken travis!) due to fanctl:

```
==> Merging PR into base
error: while querying the derivation named ‘fanctl-0.12.0’:
while evaluating the attribute ‘postPatch’ of the derivation ‘fanctl-0.12.0’ at /home/fpletz/.nox/nixpkgs/pkgs/os-specific/linux/fanctl/default.nix:5:3:
while evaluating ‘makeSearchPathOutput’ at /home/fpletz/.nox/nixpkgs/lib/strings.nix:94:42, called from /home/fpletz/.nox/nixpkgs/pkgs/os-specific/linux/fanctl/default.nix:26:20:
while evaluating ‘makeSearchPath’ at /home/fpletz/.nox/nixpkgs/lib/strings.nix:84:28, called from /home/fpletz/.nox/nixpkgs/lib/strings.nix:94:48:
while evaluating anonymous function at /home/fpletz/.nox/nixpkgs/lib/strings.nix:85:32, called from undefined position:
while evaluating ‘getOutput’ at /home/fpletz/.nox/nixpkgs/lib/attrsets.nix:453:23, called from undefined position:
while evaluating ‘override’ at /home/fpletz/.nox/nixpkgs/lib/customisation.nix:60:20, called from /home/fpletz/.nox/nixpkgs/pkgs/top-level/all-packages.nix:10908:15:
while evaluating ‘makeOverridable’ at /home/fpletz/.nox/nixpkgs/lib/customisation.nix:54:24, called from /home/fpletz/.nox/nixpkgs/lib/customisation.nix:60:29:
anonymous function at /home/fpletz/.nox/nixpkgs/pkgs/os-specific/linux/iproute/default.nix:1:1 called with unexpected argument ‘enableFan’, at /home/fpletz/.nox/nixpkgs/lib/customisation.nix:56:12
```

The reason is that fanctl uses the iproute variant with the fan patch.

Should we also remove fanctl or introduce that new derivation with an old version and the patch? @cstrahan?
