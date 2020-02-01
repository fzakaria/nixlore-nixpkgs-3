From: "bhipple" <bhipple@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.scs: init at 2.1.1
Date: Sat, 01 Feb 2020 18:35:50 +0000
Message-ID: <78897.rc373794885@nixpkgs.nixlore.dev>
In-Reply-To: <78897.rc373271630@nixpkgs.nixlore.dev>
References: <78897@nixpkgs.nixlore.dev> <78897.rc373271630@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/78897#discussion_r373794885
X-GitHub-Login: bhipple
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/scs/default.nix b/pkgs/development/python-modules/scs/default.nix
> @@ -0,0 +1,55 @@
> [...]
> +  disabled = pythonOlder "3.5";
> +
> +  src = fetchFromGitHub {
> +    owner = "bodono";
> +    repo = "scs-python";
> +    rev = "f02abdc0e2e0a5851464e30f6766ccdbb19d73f0"; # need to choose commit manually, untagged
> +    sha256 = "01ghvyylxql7jvdcwy65wf7y5qykqyqkbysy402zfhgmm9dxizgv";
> +    fetchSubmodules = true;

`${scs.src}` should work; you can view it like this:
```
λ brh nixpkgs →  tree $(nix-build -A scs.src)
/nix/store/q1alada06jhjpk7cnqjsy92pdlzpyj6n-source
├── include
│   ├── accel.h
│   ├── cones.h
...
```

You probably have to rename this one to `python-scs` to avoid infinite recursion on the `scs` name.  
https://github.com/bhipple/nixpkgs/commit/494f2efd434e8d87623b93c7b73d61c9935d8b44

In an ideal world, we would rely on just `${scs}` (the already-compiled binary package with SO) in the python package, rather than the src directly, and re-use the SO's and headers from the installed `${scs}`.  Doing so may require more patching to the setup.py, but I'd give it a shot to see if it isn't too hard, as that's the "best" solution.  In lieu of that, vendoring the binaries but sharing the src is second best, and if THAT doesn't work then we're back to the initial PR ... with the knowledge that these things may not stay in sync :)
