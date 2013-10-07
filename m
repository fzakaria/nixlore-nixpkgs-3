From: "cillianderoiste" <cillianderoiste@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Re-implement python-wrapper with buildEnv.
Date: Mon, 07 Oct 2013 00:21:17 +0000
Message-ID: <834.c25780201@nixpkgs.nixlore.dev>
In-Reply-To: <834@nixpkgs.nixlore.dev>
References: <834@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/834#issuecomment-25780201
X-GitHub-Login: cillianderoiste
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm having trouble with myEnvFun environments since this merge. 

```
plone43 = pkgs.myEnvFun {
  name = "plone43";
  buildInputs = with pkgs; [
    python27Packages.Plone pythonFull python27Packages.zc_buildout_nix stdenv
  ];
```

   };

at be67ab57, after loading the env I get:

```
plone43:[goibhniu@goibhniu:~/Projects/Plone/plone.chat]$ python -c "import sys; print len(sys.path)"
537
```

after f6e835a I get:

```
plone43:[goibhniu@goibhniu:~/Projects/Plone/plone.chat]$ python -c "import sys; print len(sys.path)"
59
```

So, none of the packages in buildInputs or their dependencies are available from the environment.

In the earlier revision I noticed that after I run load-env-plone43 I already have all the python modules for that env in $PYTHONPATH, but this is not the case after the merge.

@peti do I just need to adjust my myEnvFun expression, or do you know some other solution?
