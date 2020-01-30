From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/29] Add Mastodon package and module
Date: Thu, 30 Jan 2020 10:10:09 +0000
Message-ID: <78810.c580181001@nixpkgs.nixlore.dev>
In-Reply-To: <78810@nixpkgs.nixlore.dev>
References: <78810@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/78810#issuecomment-580181001
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Hey. This looks good to me. Is it feasible though to add mastodons npm packages to
> our node-packages set though? We are already doing this for other packages like lumo or iosevka:
> 
> https://github.com/NixOS/nixpkgs/blob/8539d5f48f9de4ba428d2ca6687712db1d9cb2b7/pkgs/development/node-packages/node-packages-v10.json#L80

Afaik there are no official user-targeted mastodon npm packages. The webapp itself is not an npm package either, but it is exposed as a nix derivation in the nixpkgs attrset (as pkgs.mastodon.mastodon-assets). The yarn/npm dependencies used to build the client are exposed at pkgs.mastodon.mastodon-js-modules.
What would be the use case for exposing the build deps, which are not user-targeted, in node-packages?
