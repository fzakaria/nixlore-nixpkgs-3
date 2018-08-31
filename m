From: "xeji" <xeji@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] doc: add installCheckTarget and installCheckFlags to manual
Date: Fri, 31 Aug 2018 18:52:39 +0000
Message-ID: <42464.c417758680@nixpkgs.nixlore.dev>
In-Reply-To: <42464@nixpkgs.nixlore.dev>
References: <42464@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42464#issuecomment-417758680
X-GitHub-Login: xeji
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This breaks eval of the nixos tests:
```
$ git rev-parse HEAD
477efb9d8752799c4de7b93289f3be35c3d7ea86

$ nix-instantiate nixos/release.nix -A tests.atd
error: stack overflow (possible infinite recursion)

... (one commit before)

HEAD is now at c49baf9da44 shotcut: 18.08 -> 18.08.14 (#45862)

$ nix-instantiate nixos/release.nix -A tests.atd
warning: you did not specify '--add-root'; the result might be removed by the garbage collector
/nix/store/5fw3r38z147h0iglyqcj0p9mm6j4lrcw-vm-test-run-atd.drv
/nix/store/5x87l52fr7049311w07agimiv2mvm428-vm-test-run-atd.drv
```

Edit: happens for all tests, not just this one.
