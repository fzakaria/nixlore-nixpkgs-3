From: "boxofrox" <boxofrox@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixpkgs.overlays not working inside NixOS containers
Date: Sat, 31 Oct 2020 00:42:35 +0000
Message-ID: <88621.c719858436@nixpkgs.nixlore.dev>
In-Reply-To: <88621@nixpkgs.nixlore.dev>
References: <88621@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/88621#issuecomment-719858436
X-GitHub-Login: boxofrox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It appears 20.09 is affected by this.  While trying to upgrade to 20.09 my containers that use personal overlays fail to build.

```sh
# nixos-rebuild test
building Nix...
building the system configuration...
error: attribute 'fuzzyd' missing, at /etc/nixos/overlays/fuzzyd/modules/fuzzyd.nix:37:17
(use '--show-trace' to show detailed location information)
```

Looking at the git history for tag 20.09, I see ab37d7e in the history, but not the revert commit a808fe4, and commit logs for `nixos/modules/virtualization/containers.nix` does not include a fix for this bug.

@jonringer
