From: "kamilchm" <kamilchm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] buildGoPackage: move `goDeps` from `JSON` to `nix`
Date: Wed, 03 Aug 2016 12:12:20 +0000
Message-ID: <17254.c237220100@nixpkgs.nixlore.dev>
In-Reply-To: <17254@nixpkgs.nixlore.dev>
References: <17254@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/17254#issuecomment-237220100
X-GitHub-Login: kamilchm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It's doable. Could you provide some examples in `nixpkgs` that will describe the exact use cases?
Besides that, even if I implement it now there are no packages in `nixpkgs` that will use it right now and I wonder if it's worth to add tens of empty files at the moment?
I opt for doing it when we find a real need of it in any new Go program introduced in the future PRs. Then I'll do it with a working example in real `nixpkgs`.

`go2nix` should reflect state of `nixpkgs` and features should flow like:
`nixpkgs` needs/use something -> manually implemented and merged package in `nixpkgs` -> `go2nix` generates new form of derivation
