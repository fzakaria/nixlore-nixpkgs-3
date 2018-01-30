From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: How to (momentarily) disable overlays ?
Date: Tue, 30 Jan 2018 19:00:51 +0000
Message-ID: <34410.c361698398@nixpkgs.nixlore.dev>
In-Reply-To: <34410@nixpkgs.nixlore.dev>
References: <34410@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/34410#issuecomment-361698398
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The logic to select overlays is [here](https://github.com/NixOS/nixpkgs/blob/master/pkgs/top-level/impure.nix#L39-L73), so the only thing that can override the home directories overlays currently is to set a non-empty `nixpkgs-overlays` `NIX_PATH` entry. So something like
```bash
NIX_PATH="nixpkgs-overlays=/var/empty:$NIX_PATH" <actual command here>
```
should work
