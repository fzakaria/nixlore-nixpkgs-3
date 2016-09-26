From: "ttuegel" <ttuegel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Removing generated Emacs packages
Date: Mon, 26 Sep 2016 03:01:32 +0000
Message-ID: <18934.c249469552@nixpkgs.nixlore.dev>
In-Reply-To: <18934@nixpkgs.nixlore.dev>
References: <18934@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/18934#issuecomment-249469552
X-GitHub-Login: ttuegel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> It seems that if they are left in place, they're just going to represent an attractive nuisance---leading users to use them, and developers to add additional packages, or update existing ones, at which point we have the worst of both worlds?

I agree, but I don't think I have the power to unilaterally remove them!

> does emacs 25.1 package.el support rollbacks, and how?

No.

> Can I bring up an exact configuration of my emacs on another machine from a declarative init.el?

Yes, except for the package _versions_. However, you can't actually do this with Nix: there aren't binaries on Hydra for Emacs packages, so once a package is updated upstream, it will fail to build and install. Of course, if your configuration is recent enough, everything will still work, but you would also get the same versions from MELPA et al.

> Also nix allows fetching from a local (source code) directory, which package.el does not?

`package.el` doesn't build from source, you want to look at `package-build.el`. The Emacs ecosystem is not setup to do builds from source, but I think Quelpa will do what you want here.

> If not for anything else, I think nix is still very useful for use with emacs packages that require non-elisp components

Yes. I don't intend to change anything about the human-created packages. I'm just talking about the machine-generated package expressions for pure-Elisp packages.
