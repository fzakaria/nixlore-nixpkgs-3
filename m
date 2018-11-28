From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] pythonPackages.drmaa: init at 0.7.9
Date: Wed, 28 Nov 2018 01:01:32 +0000
Message-ID: <50900.c442278164@nixpkgs.nixlore.dev>
In-Reply-To: <50900@nixpkgs.nixlore.dev>
References: <50900@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50900#issuecomment-442278164
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Just to set this straight: there are a lot of (hard to package) implementations that can be used, to make the package actually usable you have to specify an environment variable which points to the actual library right? (sorry if I missed something, I never used this ecosystem before ^^)

Yes. The backends are dynamically linked libraries, this is specified by the DRMAA spec.

> If that's the case, I still have some concerns about encouraging users to use a different package not built with Nix (I'm referring to `libdrmaa` and `HTCondor` here) for the full setup. If you want to use the binding in a python-based environment managed by Nix you may want to place this in an overlay (IIRC we don't have hard rules for rejecting packages though).

I would not say I encourage someone to have an impure setup. There is a way to package some of the backends (`libcondordrmaa`, the Slurm backend, maybe some others) and they will work because of the `setupHook` magic. Of course a user can implement an impure setup, say by executing
```bash
export DRMAA_LIBRARY_PATH=/opt/sge/lib/lx-amd64/libdrmaa.so
```
but is it that much different from using
```nix
pythonPackages.drmaa.override {
  libdrmaa = runCommand "libdrmaa.so" {}
                        "install -m444 /opt/sge/lib/lx-amd64/libdrmaa.so $out";
}
```
There is not much we can do to really prevent an impure setup.
 
> But here you have a setup which is pure by default (explicitly defined Python packages living inside store paths). If a user modifies this (and maybe disables sandboxing) it's obviously possible to pull in additional (implicit) dependencies, but that's IMHO not what Nix was made for :)

Absolutely pure software is useless as it has no side effects. We are implementing as much purity as we can reasonably get. My proposed expression for `pythonPackages.drmaa` provides a package that can be built purely (even in sandbox) and operate within nixpkgs python ecosystem. This is a big deal. Sure, at runtime it will have to interact with some other components via DRMAA API. In a typical HPC environment some parts of those components will need to be borrowed from the existing system for practical reasons, they will be impure. We can also estimate a price of a mistake caused by such impurity. The underlying grid software may be updated by admins and that may break the library. Bummer! Will have to look how to fix that somehow. Now imagine a user invests time into preparing a 100% "pure" setup where all libraries versioned in the Nix store. An update of grid software can still break it by changing the network protocol used by the server. Purity here exchanges one set of problems for another. If neither is better why pay more?
