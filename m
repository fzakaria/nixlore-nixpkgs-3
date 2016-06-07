From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Agree on common high-level packaging guidelines
Date: Tue, 07 Jun 2016 18:55:28 +0000
Message-ID: <16041.c224379318@nixpkgs.nixlore.dev>
In-Reply-To: <16041@nixpkgs.nixlore.dev>
References: <16041@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/16041#issuecomment-224379318
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Another question I've had:

When should older versions of packages be left in nixpkgs?

There are some cases where there's enough compatability issues and other differences to keep it and it's pretty established practice that it's not just any old version update (gnome3 vs gnome2, python3 vs python2, gtk3 vs gtk2)... I would prefer nixpkgs to be up to date as possible (rolling release) and just use old nixpkgs trees for those special cases when you need older stuff. If you look in all-packages.nix, you'll see quite a few unused older versions. I hate to break stuff but we may need to have a special policy on what's "allowed" to have older duplicates and remove the rest.
