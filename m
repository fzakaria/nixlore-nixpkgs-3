From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: macvim fails to install
Date: Mon, 18 Nov 2019 01:10:32 +0000
Message-ID: <73514.c554810984@nixpkgs.nixlore.dev>
In-Reply-To: <73514@nixpkgs.nixlore.dev>
References: <73514@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/73514#issuecomment-554810984
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Normally I'd suggest using `nix-review` to build it, but that builds with the sandbox and macvim can't build with the full sandbox (it requires the sandbox to be off or in `relaxed`).

Can do
```
nix-review pr --build-args "--option build-use-sandbox relaxed" 73592
```
or
```
nix-env -iA macvim -f https://github.com/NixOS/nixpkgs/archive/e9d1262eb2c5f675d1e7bae4185cb8c3e18d7139.tar.gz
```
