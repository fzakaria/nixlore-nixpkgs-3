From: "kamilchm" <kamilchm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] buildGoPackage: move `goDeps` from `JSON` to `nix`
Date: Mon, 25 Jul 2016 17:15:49 +0000
Message-ID: <17254.c235019293@nixpkgs.nixlore.dev>
In-Reply-To: <17254@nixpkgs.nixlore.dev>
References: <17254@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/17254#issuecomment-235019293
X-GitHub-Login: kamilchm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The `lbs.json` will be removed with this change. I didn't think deeply about development environments at this time. I want to clean up binary packages before and then move to the second case of `go2nix`, that will be development environments. I was thinking about something like `godep` where you just use `go get` to install packages and `godep save` to freeze version. I think that `go2nix save` could replace `godep` there and freeze package versions into `deps.nix`.

Current docs http://hydra.nixos.org/build/36798894/download/1/nixpkgs/manual.html#sec-language-go needs to be updated if we agree on this change.

All `deps.nix` files were generated from `libs.json` with the same versions using https://github.com/kamilchm/go2nix/blob/deps-nix/depsjson2nix.nix so the binaries should remain unchanged

`go2nix` from a branch https://github.com/kamilchm/go2nix/tree/deps-nix can generate Go packages in the new format.
