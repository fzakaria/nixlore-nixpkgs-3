From: "vyp" <vyp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Removing generated Emacs packages
Date: Mon, 26 Sep 2016 01:35:35 +0000
Message-ID: <18934.c249461558@nixpkgs.nixlore.dev>
In-Reply-To: <18934@nixpkgs.nixlore.dev>
References: <18934@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/18934#issuecomment-249461558
X-GitHub-Login: vyp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Not that I have the time or expertise to help with the workload, but does emacs 25.1 package.el support rollbacks, and how? Can I bring up an exact configuration of my emacs on another machine from a declarative init.el? This is why I really like nix in this regard.

As a sort of poor man's declarative emacs configuration, I like @jwiegley's [git submodule approach](https://github.com/jwiegly/dot-emacs) too, because it automatically gives version pinning, and rollback after an unwanted update is just a `git reset`. Many major disadvantages though:
- Requires you to put your emacs configuration under git vc (sort of).
- Doesn't work with non-git emacs packages (such as evil mode).
- Only really good for pure-elisp emacs packages.

Also nix allows fetching from a local (source code) directory, which package.el does not? (I know package.el can fetch/install from a local file.) This is nice in my opinion because it means not being limited to what is on the package archives (elpa/melpa). In this regard, nix just works and has all the features expected from a package manager.

But yes because the nix expressions are outdated a lot of the time, for the majority of emacs packages, personally I use @jwiegley's approach + [quelpa](https://github.com/quelpa/quelpa) because it's good enough for me.

All that being said, I obviously do support removing the generated emacs packages if it means less confusion and less (useless) workload, as long as the mechanism to use nix for emacs packages still exists, or did you want to remove that as well? If not for anything else, I think nix is still very useful for use with emacs packages that require non-elisp components (just want to clarify on your "need to integrate with other packages" point).
