From: "cillianderoiste" <cillianderoiste@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Document how to customize modules available to virtualenv
Date: Wed, 16 Jan 2013 23:47:48 +0000
Message-ID: <66.c12347238@nixpkgs.nixlore.dev>
In-Reply-To: <66@nixpkgs.nixlore.dev>
References: <66@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/66#issuecomment-12347238
X-GitHub-Login: cillianderoiste
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I didn't realize we had virtualenv 1.6.4, I've updated to 1.8.4 but I'm not sure if there's a way to set a custom path for --system-site-packages.

Anyway, I noticed something interesting:
- I included recursivePthLoader in a buildEnv
- set the PYTHONPATH to the site-packages dir of the nix profile e.g. /nix/var/nix/profiles/plone/lib/python2.7/site-packages
- made a virtualenv and activated it

Then I can then import modules from both the nix profile and from the virtualenv!

I'm surprised that this works, and I suspect that it breaks the expectations of virtualenv. But, it does achieve a mix of the system modules with the virtualenv modules.
