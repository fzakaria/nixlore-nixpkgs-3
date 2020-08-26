From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libav_all: use callPackages instead of callPackage
Date: Wed, 26 Aug 2020 21:27:20 +0000
Message-ID: <89028.r475871704@nixpkgs.nixlore.dev>
In-Reply-To: <89028@nixpkgs.nixlore.dev>
References: <89028@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/89028#pullrequestreview-475871704
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

diff lgtm
`libav/default.nix` returns a set, which means callPackages should be used.

```
$ nix-env -f /home/jon/.cache/nixpkgs-review/pr-89028/nixpkgs -qaP --xml --out-path --show-trace --meta
Nothing changed
https://github.com/NixOS/nixpkgs/pull/89028
$ nix-shell /home/jon/.cache/nixpkgs-review/pr-89028/shell.nix
```

Reviewed-by: jonringer <jonringer@users.noreply.github.com>
