From: "mdorman" <mdorman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: emacsWithPackages dependency resolution is broken
Date: Sat, 05 Mar 2016 10:55:34 +0000
Message-ID: <12962.c192622484@nixpkgs.nixlore.dev>
In-Reply-To: <12962@nixpkgs.nixlore.dev>
References: <12962@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/12962#issuecomment-192622484
X-GitHub-Login: mdorman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@peti So clearly you're getting the melpa magit, but the magit-popup out of pkgs/applications/editors/emacs-modes/magit/default.nix.

My first solution to this problem was to simply go nuts with creating a package set that pinned the packages I wanted plus their dependencies to the repos I wanted them from.  That did start to get tedious to manage---but it had been tedious to manage within emacs itself, too.

My second solution was to delete all the cruft and submit it as #13376.  Then the melpaStable versions started to take precedence in almost all cases---which is what I wanted---and now I just override four packages.
