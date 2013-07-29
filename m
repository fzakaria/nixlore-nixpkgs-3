From: "domenkozar" <domenkozar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Python 2.7 Full: sqlite3 module doesn't work in virtualenv
Date: Mon, 29 Jul 2013 22:16:44 +0000
Message-ID: <492.c21756147@nixpkgs.nixlore.dev>
In-Reply-To: <492@nixpkgs.nixlore.dev>
References: <492@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/492#issuecomment-21756147
X-GitHub-Login: domenkozar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@chaoflow @cillianderoiste what about putting following at the end of activate script:

``````
export PYTHONPATH=/nix/store/c6463w4i2cg23sblknkqg3kr0k365yba-python2.7-virtualenv-1.10/lib/python2.7/site-packages:/nix/store/z7pci148ppkfkql275n00qvmf6brfszs-python-readline-2.7.5/lib/python2.7/site-packages:/nix/store/ppag7jq94mbq3wy1m4ah7z3jdhshgsma-python-sqlite3-2.7.5/lib/python2.7/site-packages:/nix/store/79pdp574ifsfpdw4dg5vhn1wwqqgqjqm-python-curses-2.7.5/lib/python2.7/site-packages:/nix/store/jphvspsmv66fx7m183ffzyblx3vqgdy7-python-recursive-pth-loader-1.0/lib/python2.7/site-packages:/nix/store/hhaf38aymksj1srybhr81xdd1l71sj60-python2.7-setuptools-0.9.8/lib/python2.7/site-packages```
``````
