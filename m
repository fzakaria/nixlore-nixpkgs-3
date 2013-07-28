From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: how to customize modules available to ipython?
Date: Sun, 28 Jul 2013 13:27:48 +0000
Message-ID: <64.c21683499@nixpkgs.nixlore.dev>
In-Reply-To: <64@nixpkgs.nixlore.dev>
References: <64@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/64#issuecomment-21683499
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yes, I agree that is a risk. But it is the similar risk we take with e.g. PATH and PERL5LIB. For each program installed in your profile, every other program now has the ability to call that program through PATH.

For python wrapped programs the risk can be reduced/eliminated by simply forcing the value of PYTHONPATH, instead of appending to it. Or ensure that the program dependencies are listed in the _beginning_ of PYTHONPATH, and let the PYTHONPATH from the environment be at the very end.

Using myEnvFun would mean that you have to "load-mystuff-env" to get into a shell where things are set up. I really want a solution that enables the nix profile itself to be of some general usefulness, and saving the custom shell environments for special occasions.

I mean, we _could_ use myEnvFun things for tons of things, for example:
- python stuff: python, ipython, with custom modules
- browsing web: chromium, firefox
- photo stuff: gimp, gwenview
- scm stuff: git and mercurial
- ...

But that would be pretty cumbersome (IMO). I want my default profile to provide a kind of all-round environment where I can do most of my work, and not have to jump in and out of custom environments. I like having git in my default shell, without entering a special environment, and similarly, I like having python-construct availiable in ipython without doing anything special.

The only real issue, as far as I can see, is the mixing of python2 and python3; what should PYTHONPATH point to? Here is a python issue about adding PYTHON3PATH:
http://bugs.python.org/issue2375. It was opened in 2008 and last action was in 2010.
