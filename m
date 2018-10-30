From: "Ekleog" <Ekleog@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Opening a shell with a python library should display a big warning
Date: Tue, 30 Oct 2018 03:16:15 +0000
Message-ID: <49396.c434157097@nixpkgs.nixlore.dev>
In-Reply-To: <49396@nixpkgs.nixlore.dev>
References: <49396@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/49396#issuecomment-434157097
X-GitHub-Login: Ekleog
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@FRidh 

> First of all, nix-shell is for development of a derivation. If you just want to run something, use nix run. Problem solved.

I don't want to run something, I want to hack on `notmuch`. Problem not solved, unless `nix run` has an undocumented equivalent to `nix-shell -A`.

> Second, separating Python 2 and 3 solves just a fraction of the issues. One can mix also various Python 2 environments, which will also cause trouble, though more likely silently.

I didn't know mixing two different versions of python2 could cause trouble. However, #792 does handle the case of different python2 versions.

> And for this we have a solution: python.withPackages.

This is not a solution, this is a workaround. The current behavior is completely confusing, even if it is documented, and the existence of `python.withPackages` doesn't prevent it. If some big warning message pointing to `python.withPackages` was displayed upon entering a shell with a python package I'd agree with you, but there is none, and as you can note from my example above I did not even have python packages in my shell command line.

Basically, what I read in your message (hoping I don't read too much in it) is “well, it's documented that we do nonsense when using `nix-shell` with python packages, so wontfix”. My point is that we should either stop doing nonsense (#792), or at least fail with a big error message.
