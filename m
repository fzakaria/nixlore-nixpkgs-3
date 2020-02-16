From: "wamserma" <wamserma@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: NIX_SSHOPTS not passed properly to nix-build in nixos-rebuild.sh
Date: Sun, 16 Feb 2020 12:12:25 +0000
Message-ID: <80142.c586699245@nixpkgs.nixlore.dev>
In-Reply-To: <80142@nixpkgs.nixlore.dev>
References: <80142@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/80142#issuecomment-586699245
X-GitHub-Login: wamserma
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> reading through [NixOS/nix#1994](https://github.com/NixOS/nix/issues/1994) it seems NIX_SSHOPTS isn't supported for `ssh://` paths.
> The best thing you could do would to create custom ssh_config and pass as a parameter, described in [NixOS/nix#1994 (comment)](https://github.com/NixOS/nix/issues/1994#issuecomment-392195357)

No, `NIX_SSHOPTS` works fine when `nix-build`/ `nix build` is invoked directly. https://github.com/NixOS/nix/issues/1994 is about passing the port number in the `ssh://`-URL instead of `NIX_SSHOPTS`. This is issue is about `NIX_SSHOPTS` somehow not getting properly passed to `nix-build`/ `nix build` when called through `nixos-rebuild`. I tried some debbuging with local nixpkgs (because `nixos-rebuild` re-launches itself after updating) and tracing (ob bash and strace level) on and so forth, but couldn't pinpoint, less fix the issue on my own.
