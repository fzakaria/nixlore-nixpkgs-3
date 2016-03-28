From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] google-app-engine-python-sdk: init at 1.9.35
Date: Mon, 28 Mar 2016 12:02:43 +0000
Message-ID: <14237.c202356482@nixpkgs.nixlore.dev>
In-Reply-To: <14237@nixpkgs.nixlore.dev>
References: <14237@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/14237#issuecomment-202356482
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`buildPythonPackage` and `buildPythonPackage` are for packages that use setuptools. Some Python packages need to be installed differently, and using `mkDerivation` is the correct approach then. I see you've explained it also in the code.

I understand why you made it into two separate packages and it kind of makes sense but I don't think it is necessary.

While we discourage installing Python packages, installing a package to obtain its binaries/scripts does work. For example, `nix-env -iA pythonPackages.ipython` results in a working interpreter.

In this case, having just a `pythonPackages.google-app-engine-sdk` would be enough. It can be used as a library (e.g. with `nix-shell`) and by installing it in a profile the items in `/bin` can be used. You will have to wrap them like you already did. Whether you then rename them (or link with other names) is up to you.
