From: "cillianderoiste" <cillianderoiste@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Re-implement python-wrapper with buildEnv.
Date: Tue, 08 Oct 2013 00:11:44 +0000
Message-ID: <834.c25855964@nixpkgs.nixlore.dev>
In-Reply-To: <834@nixpkgs.nixlore.dev>
References: <834@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/834#issuecomment-25855964
X-GitHub-Login: cillianderoiste
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I guess it's a bit of a hack, but to share the same modules with other python programs included in myEnvFun, you can set PYTHONHOME in extraCmds:

```
plone43 = pkgs.myEnvFun {
  name = "plone43";
  buildInputs = with pkgs; [ 
    pythonPlone 
    pkgs.python27Packages.zc_buildout_nix
    pkgs.python27Packages.ipython
  ];
  extraCmds = ''
    export PYTHONHOME=${pythonPlone}
  '';
};
```

In this example, `buildout-nix` will pick up all modules it finds in the environment (and create symlinks to them in eggs/), and `ipython` will also have access to the same modules.

Otherwise, I don't know how to handle python programs such as IPython. @bjornfor you might be interested to look into this too.
