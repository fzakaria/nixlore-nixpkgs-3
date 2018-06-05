From: "PsyanticY" <PsyanticY@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] pythonPackages.pykdtree: init at 1.3.0
Date: Tue, 05 Jun 2018 15:39:42 +0000
Message-ID: <41355.c394757757@nixpkgs.nixlore.dev>
In-Reply-To: <41355@nixpkgs.nixlore.dev>
References: <41355@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41355#issuecomment-394757757
X-GitHub-Login: PsyanticY
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@xeji  Thanks for the explanation didn't know about that. In the mean time i was able to add openmp as build input by passing it as follow

```
 pykdtree = callPackage ../development/python-modules/pykdtree {
    inherit (pkgs.llvmPackages) openmp;
  };
```

What do you recommend ? use `openmp` or not (if the current fix do work)
