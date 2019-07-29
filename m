From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python: wxPython: init at 4.0.6
Date: Mon, 29 Jul 2019 02:57:21 +0000
Message-ID: <64047.c515827014@nixpkgs.nixlore.dev>
In-Reply-To: <64047@nixpkgs.nixlore.dev>
References: <64047@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/64047#issuecomment-515827014
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@deliciouslytyped your installCheckPhases are being overriden most likely because you're using a `buildPythonPackage` which will override those attrs [here or a related build helper](https://github.com/NixOS/nixpkgs/blob/9a7492665bad0a6bc772e855634742ba2626801a/pkgs/development/interpreters/python/build-python-package-setuptools.nix#L37). 

```
/nix/store/dwi186iqm6p3kfncfsl62fbfwfry1yci-python3-3.7.3/bin/python3.7: can't open file 'nix_run_setup'
``` 
This will happen if you override the buildPhase, but use the default checkPhase. If you're using installCheckPhase, i would move it to checkPhase. Or even better yet, try to use the preCheck, and postCheck hooks if it fits your problem domain.
