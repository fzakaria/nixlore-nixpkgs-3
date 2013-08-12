From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] pypi2nix - generating packages from pypi
Date: Mon, 12 Aug 2013 17:45:14 +0000
Message-ID: <815.c22511290@nixpkgs.nixlore.dev>
In-Reply-To: <815@nixpkgs.nixlore.dev>
References: <815@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/815#issuecomment-22511290
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@garbas: This looks really cool! Some questions:

Does it handle specific versions of python modules? I'm guessing yes because of this line in your patch:

```
propagatedBuildInputs = [ pythonPackages."Distutils2-1.0a4" ];
```

I'm guessing that `python-packages.json` is the hand-written input to pypi2nix? If so, why do you have to tell pypi2nix what the buildinputs of packages are? Doesn't the pypi database say that?

```
+      "lxml": {
+        "buildInputs": [ "pkgs.libxml2", "pkgs.libxslt" ],
+        "doCheck": false
+      },
```

Or are you actually _overriding_ pypi dependency information (I see you have a "override" section).

I hope these are not too dumb questions! :-)
