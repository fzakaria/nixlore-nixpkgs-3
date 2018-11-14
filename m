From: "samueldr" <samueldr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] Fix meta.tests system
Date: Wed, 14 Nov 2018 02:18:18 +0000
Message-ID: <50233.c438512807@nixpkgs.nixlore.dev>
In-Reply-To: <50233@nixpkgs.nixlore.dev>
References: <50233@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50233#issuecomment-438512807
X-GitHub-Login: samueldr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
env -i nix-build -I . --option restrict-eval true ./nixos/release.nix -A tests.openssh
error: access to path '/nix/store/x29rrys4gmskxpzngwibnmriigycnb79-nixpkgs' is forbidden in restricted mode
(use '--show-trace' to show detailed location information)
```

This currently stops ofborg from testing tests, and I would hazard a guess it will also fail on Hydra.
