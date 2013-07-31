From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python: append paths from PYTHON<VERSION>PATH env var to sys.path
Date: Wed, 31 Jul 2013 19:19:06 +0000
Message-ID: <792.c21888176@nixpkgs.nixlore.dev>
In-Reply-To: <792@nixpkgs.nixlore.dev>
References: <792@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/792#issuecomment-21888176
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@iElectric: I don't think this is as bad as you think.
- It will only take effect if recursive-pth-loader is used. If you use pkgs.python you are not affected. (But if you use pkgs.pythonFull you'll get it.)
- Wrapped python programs control what environment variables they accept and their priorities (prefix vs postfix). So the possible extra modules you get from the nix profile can easily be ignored in wrappers, even if the wrappers use pkgs.pythonFull. So, IMO, adding this (and the PYTHON<VERSION>PATH export in NixOS) will not cause major problems. It just means we have to make wrappers that put their dependencies _first_ in PYTHONPATH :-)

Btw, since wicd has been mentioned a couple of times, I took a look at it. It is actually a broken wrapper, because it puts PYTHONPATH from the environment _first_ in the PYTHONPATH passed to python. So by putting a incompatible module in PYTHONPATH you can break it. Wrappers like this is fixed simply by ensuring that the package dependencies are listed first in PYTHONPATH.

Lastly, this PR will improve purity, at least for me, because I currently have
```
export PYTHONPATH=~/.nix-profile/lib/python2.7/site-packages/
```
in .bashrc, so that I can have have some extra stuff in ipython and spyder (Python IDE). But _that_ is impure! It totally disregards python version differences...
