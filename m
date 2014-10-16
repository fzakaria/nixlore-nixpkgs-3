From: "domenkozar" <domenkozar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python: append paths from PYTHON<VERSION>PATH env var to sys.path
Date: Thu, 16 Oct 2014 11:39:35 +0000
Message-ID: <792.c59348861@nixpkgs.nixlore.dev>
In-Reply-To: <792@nixpkgs.nixlore.dev>
References: <792@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/792#issuecomment-59348861
X-GitHub-Login: domenkozar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@bjornfor half a year later we have `pythonFullBuildEnv` where you'll have to modify `.nixpkgs/config.nix`:

```
  pythonPlone = pkgs.pythonFullBuildEnv.override {
     extraLibs = with pkgs.python27Packages; [ Plone ];
   };
```
