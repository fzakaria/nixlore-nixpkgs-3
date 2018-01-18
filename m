From: "srhb" <srhb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] kubernetes: 1.7.9 -> 1.9.1
Date: Thu, 18 Jan 2018 16:04:34 +0000
Message-ID: <33954.c358693261@nixpkgs.nixlore.dev>
In-Reply-To: <33954@nixpkgs.nixlore.dev>
References: <33954@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/33954#issuecomment-358693261
X-GitHub-Login: srhb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@grahamc I haven't looked into it, but the tests are sufficiently different from the others in release.nix that the naive approach doesn't work:

```
❯ nix-build nixos/release.nix -A tests.kubernetes.rbac --arg supportedSystems '[ "x86_64-linux" ]'
error: attribute 'meta' missing, at /home/sarah/src/nixpkgs/lib/customisation.nix:172:10
```

Hydra knows how to do it, clearly, but I'm not sure whether ofborg does the exact same thing.
