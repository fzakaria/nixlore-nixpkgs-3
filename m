From: "bhipple" <bhipple@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.pythondaemon: rename to pythonPackages.python-daemon
Date: Fri, 05 Oct 2018 01:56:10 +0000
Message-ID: <47897.c427222970@nixpkgs.nixlore.dev>
In-Reply-To: <47897@nixpkgs.nixlore.dev>
References: <47897@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47897#issuecomment-427222970
X-GitHub-Login: bhipple
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@FRidh what do we think about these kinds of refactorings and using the trace function to leave a deprecated warning?  I think `python-daemon` is a much better name for this, since it matches the module and pypi names.  

```
λ brh nixpkgs →  nix-build . -A pythonPackages.python-daemon
/nix/store/bc4lr49nw788g83zmnbma99iiz6rqv6z-python2.7-python-daemon-2.2.0

λ brh nixpkgs →  nix-build . -A pythonPackages.pythondaemon
trace: DEPRECATED: pythondaemon has been renamed to python-daemon
/nix/store/bc4lr49nw788g83zmnbma99iiz6rqv6z-python2.7-python-daemon-2.2.0
```

I see a handful of inconsistently named python packages, and if it's not too much hassle would like to update some of them to accurately reflect their module names.
