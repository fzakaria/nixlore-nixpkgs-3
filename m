From: "mdorman" <mdorman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `emacsWithPackages` is broken after staging merge
Date: Wed, 03 Jan 2018 18:12:01 +0000
Message-ID: <33380.c355084166@nixpkgs.nixlore.dev>
In-Reply-To: <33380@nixpkgs.nixlore.dev>
References: <33380@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/33380#issuecomment-355084166
X-GitHub-Login: mdorman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

A quick addendum: if you're intending to use the command above as input to `git bisect run`, you need to amend it to make sure that it gives back a result that won't exit early:
```
nix-shell --packages 'emacsWithPackages (p: with p.melpaPackages; [use-package])' --no-build-output --command "emacs --no-window-system --quick --batch --eval \"(require 'use-package)\" || false"
```
