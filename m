From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Fix makewrapper unsupported args
Date: Tue, 08 Aug 2017 18:58:59 +0000
Message-ID: <25185.c321050092@nixpkgs.nixlore.dev>
In-Reply-To: <25185@nixpkgs.nixlore.dev>
References: <25185@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/25185#issuecomment-321050092
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This breaks several packages:
```
installing

Builder called die: makeWrapper doesn't understand the arg /homeless-shelter
Backtrace:
88 makeWrapper /nix/store/ixm1iljz3bgl04z4c2k2nvmq9wian9qh-hook/nix-support/setup-hook
129 wrapProgram /nix/store/ixm1iljz3bgl04z4c2k2nvmq9wian9qh-hook/nix-support/setup-hook
987 genericBuild /nix/store/0ifjmsk5s6nqxz5wlkb2c78xf1213dkc-stdenv/setup
2 main /nix/store/9krlzvny65gdc8s7kpb6lkx8cd02c25b-default-builder.sh

builder for ‘/nix/store/67l8nyc4b7rbyld7clby9lkibraphn9q-nix-prefetch-git.drv’ failed with exit code 1
```
https://hydra.nixos.org/build/58313566#tabs-summary
