From: "dtzWill" <dtzWill@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: NIX_PATH is polluted when setting nix.nixPath
Date: Tue, 05 Feb 2019 15:51:29 +0000
Message-ID: <55273.c460689857@nixpkgs.nixlore.dev>
In-Reply-To: <55273@nixpkgs.nixlore.dev>
References: <55273@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/55273#issuecomment-460689857
X-GitHub-Login: dtzWill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Eek, sorry! Forest for the trees.  So the problem is that currently no matter what `nix.nixPath` is set to, extraInit will prepend `~/.nix-defexpr/channels` which effectively changes the user's observed `NIX_PATH`.

Previously we incorrectly added unexpanded '$HOME/.nix-defexpr/channels' which is no good although I think mostly caused nix to complain a lot (and lack of channels on `NIX_PATH` presumably).

The clean-simple solution is to delete the extraInit (and don't put it in sessionVariables as it was either).  And then solve that problem as we think best.. basically re-open #38351 and try again.
Probably by ironing out exactly when user's channels should be expected to be on NIX_PATH based on which configurations used.

Thoughts?
