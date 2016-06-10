From: "kamilchm" <kamilchm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] go2nix: 20160307 -> 0.1.0
Date: Fri, 10 Jun 2016 10:14:48 +0000
Message-ID: <16103.c225146115@nixpkgs.nixlore.dev>
In-Reply-To: <16103@nixpkgs.nixlore.dev>
References: <16103@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/16103#issuecomment-225146115
X-GitHub-Login: kamilchm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I looked back how `goPackages` work before the rework and for me it looks like there were only the `bin` attribute that was used as `top-level` package.
I changed `go2nix` to target `go2nix.bin`.
If we agree that this is right I need to change it for other packages from https://github.com/NixOS/nixpkgs/pull/16017#discussion_r65868817.
This should keep all packages extracted from `goPackages` backward compatible but I think we should to fix `buildGoPackage` to produce all outputs by default.
