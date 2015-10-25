From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: python: can not use imperatively installed packages as libraries
Date: Sun, 25 Oct 2015 11:11:16 +0000
Message-ID: <10597.c150912580@nixpkgs.nixlore.dev>
In-Reply-To: <10597@nixpkgs.nixlore.dev>
References: <10597@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/10597#issuecomment-150912580
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Whether this is to be expected I am not sure, perhaps @domenkozar or @chaoflow can explain? I still find this confusing myself as well. 

Anyhow, I can recommend using nix-shell. E.g.

```
nix-shell -p python27Packages.numpy
```

gives you an environment which has numpy and all its dependencies in it. You can then simply run `python` to get a Python interpreter which has access to all specified modules. Adding multiple packages is easy as well:

```
nix-shell -p python34Packages.scipy python34Packages.notebook
```

In this case scipy, and the Jupyter Notebook are installed along with all dependencies.
