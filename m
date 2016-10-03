From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Add Rambox and Franz messengers
Date: Mon, 03 Oct 2016 16:41:28 +0000
Message-ID: <19197.c251157659@nixpkgs.nixlore.dev>
In-Reply-To: <19197@nixpkgs.nixlore.dev>
References: <19197@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/19197#issuecomment-251157659
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Well regarding the state of npm packaging, your current package is probably simpler, then building from source.
You can test i686 by doing:
```
nix-build -E 'with import <nixpkgs> { }; callPackage_i686 ./default.nix { }'
```
in the package directory and then inspect the software located behind the `result` symlink.
