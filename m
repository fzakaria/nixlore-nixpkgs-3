From: "jeff-hykin" <jeff-hykin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixUnstable: error - disabled experimental feature
Date: Fri, 29 Apr 2022 12:40:09 +0000
Message-ID: <80332.c1113266169@nixpkgs.nixlore.dev>
In-Reply-To: <80332@nixpkgs.nixlore.dev>
References: <80332@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/80332#issuecomment-1113266169
X-GitHub-Login: jeff-hykin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For anyone else getting here, it took me an embarrassingly long time to figure out that CLI command is supposed to literally look like this:
```
nix --extra-experimental-features nix-command --extra-experimental-features flakes flake lock A_FLAKE_URL
``` 
(when trying to do: `nix flake lock A_FLAKE_URL`)


Not this
```
nix --extra-experimental-features flake flake lock A_FLAKE_URL
``` 

Or this
```
nix --extra-experimental-features flakes flake lock A_FLAKE_URL
``` 

Or this
```
nix  flake lock A_FLAKE_URL --extra-experimental-features
``` 

Or this
```
nix --extra-experimental-features nix flake lock A_FLAKE_URL 
```
