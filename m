From: "kamilchm" <kamilchm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] buildGoPackage: move `goDeps` from `JSON` to `nix`
Date: Mon, 01 Aug 2016 08:24:18 +0000
Message-ID: <17254.c236518698@nixpkgs.nixlore.dev>
In-Reply-To: <17254@nixpkgs.nixlore.dev>
References: <17254@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/17254#issuecomment-236518698
X-GitHub-Login: kamilchm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@zimbatm in the current form you need to make sure that proper `fetch`es are propagated from `default.nix`. `go2nix` helps you to introduce and update packages, but you as a maintainer need to fine tune it.

If I understand you correctly you want `deps.nix` to be pure like:
``` nix
[
  {
    goPackagePath = "bitbucket.org/ww/goautoneg";
    rev = "75cd24fc2f2c2a2088577d12123ddee5f54e0675";
    sha256 = "19khhn5xhqv1yp7d6k987gh5w5rhrjnp4p0c6fyrd8z6lzz5h9qi";
  }
  {
    goPackagePath = "golang.org/x/crypto";
    rev = "1f22c0103821b9390939b6776727195525381532";
    sha256 = "1acy12f396sr3lrnbcnym5q72qnlign5bagving41qijzjnc219m";
  }
]
```
and make an utility in `buildGoPackage` that will translate it to nix `srcs`. I we want to do it that way, we need to implement https://golang.org/cmd/go/#hdr-Remote_import_paths in `nix` that are now implemented in Go and used by `go2nix` https://github.com/golang/go/blob/7bc40ffb05d8813bf9b41a331b45d37216f9e747/src/cmd/go/vcs.go#L817.
The most hard part of it will be:

> If the import path is not a known code hosting site and also lacks a version control qualifier, the go tool attempts to fetch the import over https/http and looks for a <meta> tag in the document's HTML <head>.

So build of a Go package will have to call a site and parse HTML to know code location and make proper `src`.
Another thing is that there can be package fork that need to be used instead of its origin, like optional `repo` in https://glide.readthedocs.io/en/latest/glide.yaml/

The most important question for me here is if we want to replace `deps.json`/`libs.json` with per binary `deps.nix` without any helpers because it's just better to have deps in one enclosed `nix` file or we can withdraw this PR and come later with a more complete solution implemented in `nix`?
