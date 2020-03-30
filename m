From: "michaelpj" <michaelpj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] RFC: Force "dev" output in case of static builds
Date: Mon, 30 Mar 2020 21:23:33 +0000
Message-ID: <83793.c606259205@nixpkgs.nixlore.dev>
In-Reply-To: <83793@nixpkgs.nixlore.dev>
References: <83793@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/83793#issuecomment-606259205
X-GitHub-Login: michaelpj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Perhaps a stupid suggestion, but: what would happen if we put the `nix-support/propagated-build-inputs` itself into a separate output? Then if `foo` depends on `bar` which depends on `baz`, a static build of `foo` could depend on `bar.staticLibs` which would propagate the appropriate things.
