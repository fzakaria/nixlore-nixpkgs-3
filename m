From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: how to customize modules available to ipython?
Date: Tue, 23 Jul 2013 23:43:26 +0000
Message-ID: <64.c21454464@nixpkgs.nixlore.dev>
In-Reply-To: <64@nixpkgs.nixlore.dev>
References: <64@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/64#issuecomment-21454464
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I can think of two alternatives.

(1) If ~/.nix-profile/... is added to PYTHONPATH (like we do with PATH, PERL5LIB etc), then ipython would automatically pick it up. And so would regular python (pkgs.pythonFull will, pkgs.python will not, because of some recursivePthLoader thing that it's missing).

I think the only issue with this approach is that we'd have to chose which python version to point PYTHONPATH to. Either the python 2.x directory, ~/.nix-profile/lib/python2.7/site-packages/ or the similar for the 3.x series. Python 2.7.x will be the last of the python 2.x series, so "python2.7" is a safe string to use for the 2.x series. I don't know how python names the corresponding 3.x directory, will there be python3.2, python3.3 etc?

This feels like something that should be fixed in the python interpreter by having it read a PYTHON2PATH or PYTHON3PATH variable. Maybe we should suggest it upstream. IMHO, it is the only sane solution to mixing python 2 and 3 in the same environment anyway.

(2) Another approach to managing PYTHONPATH is having each python package add a shell snippet in <pkg>/etc/profile.d/\* which augments PYTHONPATH. /etc/profile can source these shell snippets. This will however not enable python2 and 3 in the same environment, but it lets the user select whether to have a python2 or python3 environment, simply based on the packages that he installs to the profile. So it is more "automatic".

Downsides to the latter approach is that python it will not automatically pick up newly installed modules; you have to start a new shell for it to find them. Also, it differs from how we do it with perl and regular binaries. I think that having PERL5LIB and PATH "statically" pointed to the profile and not being augmented individually by packages is a good thing. Mostly because it means you can install something and start using it within the same shell.
