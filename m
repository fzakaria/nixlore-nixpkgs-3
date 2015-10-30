From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Jupyter Notebook service
Date: Fri, 30 Oct 2015 10:09:32 +0000
Message-ID: <10713@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/10713
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We have packages for Jupyter Notebook as well as Python kernels and also an Haskell kernel.
Furthermore, there is a notebook service although this one is specific to Haskell (`nixos/modules/services/misc/ihaskell.nix`).

I think it would be nice if we would have a generic notebook service and where we can specific which kernels we want to have. We could base this on the iHaskell service and perhaps have an attribute like:

```
 kernels = [ python27Packages.ipython python35Packages.ipython ihaskell irkernel ]
```

What do you think?
cc potential users @datakurre @edwtjo @Profpatsch @bjornfor

---
GitHub: https://github.com/NixOS/nixpkgs/issues/10713
