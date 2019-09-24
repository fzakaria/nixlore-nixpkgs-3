From: "arianvp" <arianvp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: update-users-groups.pl is broken when running NixOS tests interactively
Date: Tue, 24 Sep 2019 16:46:21 +0000
Message-ID: <69365.c534645389@nixpkgs.nixlore.dev>
In-Reply-To: <69365@nixpkgs.nixlore.dev>
References: <69365@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/69365#issuecomment-534645389
X-GitHub-Login: arianvp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Okay I can _only_ reproduce when running the tests interactively like:

```
$(nix-build ./test.nix -A driver)/bin/nixos-run-vms
```

It succeeds when running:

```
nix-build ./test.nix
```
