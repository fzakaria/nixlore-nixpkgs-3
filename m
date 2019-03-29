From: "vbgl" <vbgl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ocamlPackages.re2: fix build on darwin
Date: Fri, 29 Mar 2019 11:09:38 +0000
Message-ID: <58359.c477960053@nixpkgs.nixlore.dev>
In-Reply-To: <58359@nixpkgs.nixlore.dev>
References: <58359@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/58359#issuecomment-477960053
X-GitHub-Login: vbgl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You can tweak your `NIX_PATH` environment variable to point to the head of this PR, e.g.,

~~~
NIX_PATH=nixpkgs=https://github.com/vbgl/nixpkgs/tarball/394aca4a71a45a3041cb275aae612641fb30ace0 nix-shell -p ocamlPackages.ocaml ocamlPackages.findlib ocamlPackages.re2
~~~
