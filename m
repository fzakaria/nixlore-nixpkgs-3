From: "peti" <peti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Re-implement python-wrapper with buildEnv.
Date: Mon, 23 Sep 2013 17:32:35 +0000
Message-ID: <834.c24937720@nixpkgs.nixlore.dev>
In-Reply-To: <834@nixpkgs.nixlore.dev>
References: <834@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/834#issuecomment-24937720
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@garbas, I cannot re-produce the error you reported. This is a build of your expression using the current `master` branch:

```
$ git checkout master
Switched to branch 'master'
$ nix-build -o /tmp/test ~/test.nix -I nixpkgs=/home/simons/.nix-defexpr
/nix/store/9biw8xbik5na04i3lq2pd44r5zq89qw8-buildout-plone-env
```

And this is the same build run in the current `new-python-wrapper` branch:

```
$ git checkout new-python-wrapper 
Switched to branch 'new-python-wrapper'
$ nix-build -o /tmp/test ~/test.nix -I nixpkgs=/home/simons/.nix-defexpr
/nix/store/x0hz6b0wh1rpd25lcfhydw38lw85agd3-buildout-plone-env
```

Both work fine. 

What I find strange about your build log is that the expression `buildout-plone-env` doesn't even show up in the list of things that Nix attempts to build! Is it possible that there was some kind of mix-up when you ran those tests?
