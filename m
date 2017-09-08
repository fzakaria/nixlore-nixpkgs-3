From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] slock: adds ability to add custom patches
Date: Fri, 08 Sep 2017 14:49:35 +0000
Message-ID: <29108.c328123902@nixpkgs.nixlore.dev>
In-Reply-To: <29108@nixpkgs.nixlore.dev>
References: <29108@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/29108#issuecomment-328123902
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

How about using:

```nix
{
  nixpkgs.config.packageOverrides = pkgs: {
    slock = pkgs.slock.overrideDerivation (old: {
      patches = [ ./patch.diff ];
    });
  };
}
```

instead?
