From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Unable to pass crossSystem as an argument to nix-build
Date: Wed, 26 Apr 2017 00:31:05 +0000
Message-ID: <25215.c297203644@nixpkgs.nixlore.dev>
In-Reply-To: <25215@nixpkgs.nixlore.dev>
References: <25215@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/25215#issuecomment-297203644
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I suspect the issue is with impure.nix because this seems to work fine:

```sh
nix-build pkgs/top-level/default.nix --arg crossSystem "import ./crosspkgs.nix" --arg localSystem "{system = builtins.currentSystem;}" -A pkgs.hello
```
