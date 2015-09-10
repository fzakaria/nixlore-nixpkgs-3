From: "vbgl" <vbgl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: ocaml packaging seems broken e.g. ocsigen
Date: Thu, 10 Sep 2015 20:48:49 +0000
Message-ID: <9749.c139374721@nixpkgs.nixlore.dev>
In-Reply-To: <9749@nixpkgs.nixlore.dev>
References: <9749@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/9749#issuecomment-139374721
X-GitHub-Login: vbgl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

My bad. The link is not what I expected. You can just clone the branch `fix-ocsigen` from my fork of `nixpkgs`.

```
git clone -b fix-ocsigen --depth 1 https://github.com/vbgl/nixpkgs
# local environment with ocsigenserver
NIX_PATH=. nix-shell -p ocamlPackages.ocsigen_server
# or to install it
nix-env -f nixpkgs -iA ocamlPackages.ocsigen_server
```
