From: "moyamo" <moyamo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: emacs: too many subdirs included in load-path
Date: Fri, 15 Mar 2019 07:07:18 +0000
Message-ID: <57622.c473181264@nixpkgs.nixlore.dev>
In-Reply-To: <57622@nixpkgs.nixlore.dev>
References: <57622@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/57622#issuecomment-473181264
X-GitHub-Login: moyamo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Okay so this is what I figured out so far. Before https://github.com/NixOS/nixpkgs/commit/d17d18ad81c07af2646a631e9ed129c54871b7a7 if a package listed `emacs` as a dependency and you included it in `emacsWithPackages` then `subdirs.el` is linked in the `site-lisp`. After https://github.com/NixOS/nixpkgs/commit/d17d18ad81c07af2646a631e9ed129c54871b7a7  `subdirs.el` is always linked in the `site-lisp`. 

Since `realgud` lists `emacs` as a dependency, it would have linked `subdirs.el` into the site lisp even before https://github.com/NixOS/nixpkgs/commit/d17d18ad81c07af2646a631e9ed129c54871b7a7 .

Have you ever got `realgud` working with nix?
