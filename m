From: "kamilchm" <kamilchm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] buildGoPackage: move `goDeps` from `JSON` to `nix`
Date: Mon, 25 Jul 2016 18:07:46 +0000
Message-ID: <17254.c235034501@nixpkgs.nixlore.dev>
In-Reply-To: <17254@nixpkgs.nixlore.dev>
References: <17254@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/17254#issuecomment-235034501
X-GitHub-Login: kamilchm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@avnik you can't generate `deps.nix` without `sha` of all package dependencies. Both [Glide](https://github.com/Masterminds/glide/blob/master/glide.lock) and [Godep](https://github.com/tools/godep/blob/master/Godeps/Godeps.json) doesn't provide any checksums other than git `rev`.
So if you want to generate `deps.nix` for any of these you still have to download all packages with those tools. And if you do it all the deps will be available under current `GOPATH` so you could use `go2nix save` then without any special care for `glide` or `godep`.
