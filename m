From: "garbas" <garbas@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] PythonFull improvements
Date: Sun, 12 Oct 2014 18:17:12 +0000
Message-ID: <4495.c58814200@nixpkgs.nixlore.dev>
In-Reply-To: <4495@nixpkgs.nixlore.dev>
References: <4495@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/4495#issuecomment-58814200
X-GitHub-Login: garbas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

i would rename `pythonFullWithPkgs` to `createEnv` and place it on python attr path itself eg. python27.createEnv, python26.createEnv. as you said it about creating python environments and lets call it then something similar.

those of you who work with python+nixpkgs you might notice that how we handle python is fairly broken, since what can happen is that in python environment we create multiple versions of the same package can be placed in PYTHONPATH. what is even more scary is that this many times happens silently and while you think your project is using version you specified you are actually using some other version which got pulled in as dependency of some other package.

anyway +1 for the change i'll test it this week on our code and report back if there are any errors, but please lets use some more saner naming.
