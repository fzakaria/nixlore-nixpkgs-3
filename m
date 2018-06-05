From: "xeji" <xeji@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] pythonPackages.pykdtree: init at 1.3.0
Date: Tue, 05 Jun 2018 12:00:30 +0000
Message-ID: <41355.c394682999@nixpkgs.nixlore.dev>
In-Reply-To: <41355@nixpkgs.nixlore.dev>
References: <41355@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41355#issuecomment-394682999
X-GitHub-Login: xeji
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Apparently `openmp` is in `llvmPackages.openmp`, so you can add it like this (I didn't check if it really works, just copied from another package):

```
pykdtree = callPackage ../development/python-modules/pykdtree { 
  inherit (llvmPackages) openmp;
};
```

But disabling it should also be fine, so let's try that first.

@GrahamcOfBorg build  pythonPackages.pykdtree python3Packages.pykdtree
