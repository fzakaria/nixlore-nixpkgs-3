From: "takeda" <takeda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fetchgitPrivate: Remove fetcher
Date: Thu, 19 Dec 2019 02:56:25 +0000
Message-ID: <73406.c567308426@nixpkgs.nixlore.dev>
In-Reply-To: <73406@nixpkgs.nixlore.dev>
References: <73406@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/73406#issuecomment-567308426
X-GitHub-Login: takeda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@adisbladis So I just learned that this removal happened, I used `fetchgitPrivate` in combination with `buildGoPackage` like this:
```
  buildGoPackage = pkgs.buildGoPackage.override {
    go = pkgs.go_1_13;
    fetchgit = pkgs.fetchgitPrivate;
  };
```

like this and it allowed me to use nix with packages that had private repos, any idea how I can do that without it? If there's a way to do it with `buildGoModule` that would be even better.
