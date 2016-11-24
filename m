From: "garbas" <garbas@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: elm2nix
Date: Thu, 24 Nov 2016 09:25:00 +0000
Message-ID: <20601.c262728555@nixpkgs.nixlore.dev>
In-Reply-To: <20601@nixpkgs.nixlore.dev>
References: <20601@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/20601#issuecomment-262728555
X-GitHub-Login: garbas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi,

I would be -1 on having this information in ``nixpkgs`` and updating them in place. I would rather see a new repository eg. ``nixpkgs-elm`` which would accept ``nixpkgs`` as an input. I started this for python I think could easily setup the same thing for Elm.

I find it more and more that when working on different project you also need to pick different revision of ``nixpkgs``. Having a collection of language specific packages and switching between different ``nixpkgs`` version is a crucial for me this days.

ofcourse ``nixpks-elm`` repository can also have an entry in ``nixpkgs`` via fetchGitHub for specific revision.

for those interested in Elm. there actually already is elm2nix command but you need to check the files and comments in ``pkgs/development/compilers/elm``. At Mozilla we then have an update script which runs this on nightly basis: https://github.com/mozilla-releng/services/blob/master/nix/lib/default.nix#L384. for now this is working ok but it would be even better if we would have this already packaged in nix.

my 2c
