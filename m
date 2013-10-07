From: "cillianderoiste" <cillianderoiste@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Re-implement python-wrapper with buildEnv.
Date: Mon, 07 Oct 2013 20:28:39 +0000
Message-ID: <834.c25842175@nixpkgs.nixlore.dev>
In-Reply-To: <834@nixpkgs.nixlore.dev>
References: <834@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/834#issuecomment-25842175
X-GitHub-Login: cillianderoiste
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think I get it now:

```
pythonPlone = pkgs.pythonFull.override {
   extraLibs = with pkgs.python27Packages; [ Plone ];
};

plone43 = pkgs.myEnvFun {
  name = "plone43-new";
  buildInputs = with pkgs; [ pythonPlone python27Packages.zc_buildout_nix ];
};
```

Which is very nice IMO, and if I'm not mistaken, it's way way faster to start up python too! Thanks @peti!
