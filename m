From: "liketechnik" <liketechnik@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Kontact does find Kontact/Plugin service type -> empty window
Date: Fri, 31 Dec 2021 11:45:47 +0000
Message-ID: <41426.c1003355413@nixpkgs.nixlore.dev>
In-Reply-To: <41426@nixpkgs.nixlore.dev>
References: <41426@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/41426#issuecomment-1003355413
X-GitHub-Login: liketechnik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Adding 

```nix
  environment.sessionVariables = {
    NIX_PROFILES = "${lib.concatStringsSep " " (lib.reverseList config.environment.profiles)}";
  };
```

indeed fixes the issue for me.

Because the problem is not unique to kontact and the variable also isn't specific to kontact, I don't think the variable should be defined/changed just for kontact, though I'm not nearly experienced enough with nix to have any idea where to put it. Therefore I unfortunately don't see myself in the position to open a PR for this (I'm happy to tackle this with some guidance though ;)
