From: "Gabriella439" <Gabriella439@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] `NIX_PATH`-free `nixpkgs`
Date: Mon, 06 Nov 2017 17:45:28 +0000
Message-ID: <30399.c342228070@nixpkgs.nixlore.dev>
In-Reply-To: <30399@nixpkgs.nixlore.dev>
References: <30399@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/30399#issuecomment-342228070
X-GitHub-Login: Gabriella439
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@domenkozar: Why not just:

```bash
$ export NIX_PATH=nixpkgs=$(nix-build --no-out-link ./nixpkgs.nix)
```

... where `./nixpkgs.nix` is:

```nix
import ./fetchNixpkgs.nix { rev = "..."; sha256 = "..."; }
```
