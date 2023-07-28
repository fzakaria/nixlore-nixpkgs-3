From: "silviogutierrez" <silviogutierrez@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Difficulty using pip in a venv
Date: Fri, 28 Jul 2023 04:06:40 +0000
Message-ID: <71178.c1654968252@nixpkgs.nixlore.dev>
In-Reply-To: <71178@nixpkgs.nixlore.dev>
References: <71178@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/71178#issuecomment-1654968252
X-GitHub-Login: silviogutierrez
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@jraygauthier : years later, I took another stab at getting rid of virtualenv and using the built in `python -m venv` method. You'd think this would have taken over by now.

And yet inside nix, `python39` and `python310` would create venvs (not virtualenvs) without pip. Couldn't figure out why.

Turns out, it was because I had `python39Packages.pip` or `python310Packages.pip` as well. It's *very* counterintuitive, and I don't quite know why. But removing that and leaving *just* `python39` (no `python39Packages.virtualenv` either) made it work.
