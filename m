From: "kamilchm" <kamilchm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [WIP] caddy: 0.8.3 -> 0.9
Date: Fri, 12 Aug 2016 07:52:53 +0000
Message-ID: <17680.c239383578@nixpkgs.nixlore.dev>
In-Reply-To: <17680@nixpkgs.nixlore.dev>
References: <17680@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/17680#issuecomment-239383578
X-GitHub-Login: kamilchm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@davidak you added `github.com/lucas-clemente/quic-go` as a include from https://github.com/NixOS/nixpkgs/blob/master/pkgs/development/go-modules/libs.json
but it isn't there. Sadly `include` utility don't write errors about missing includes :( listed packages are used for filtering `libs.json`.
To correct this error you can add `github.com/lucas-clemente/quic-go` with its `url`, `rev` and `sha` to `libs.json` or add it explicitly to caddy `deps.json` like in example https://github.com/NixOS/nixpkgs/blob/master/doc/languages-frameworks/go.xml#L78

If you want to use https://github.com/kamilchm/go2nix/tree/v0.1.0 to generate `deps.json` you need to have working development environment for caddy with all its dependencies in `GOPATH`. You can use `go2nix save` then and all needed dependencies will be written to `deps.json`.
