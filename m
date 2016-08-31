From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Add Python libraries in neuron package
Date: Wed, 31 Aug 2016 11:33:46 +0000
Message-ID: <17914.c243737228@nixpkgs.nixlore.dev>
In-Reply-To: <17914@nixpkgs.nixlore.dev>
References: <17914@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/17914#issuecomment-243737228
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I see, thanks for the example @rqcy .

Certain applications have a built-in interpreter that can be used to write plugins, e.g. FreeCAD, in which case you might want to use additional modules, like numpy. 

But sometimes, you want to use the libraries offered by the program, like you seem to want to do with Neuron. If you want to use it like this, then it makes sense to make this package available as a Python library. 

@adevress I recommend making the `python` parameter optional, that is, `python ? null`, and keep it as `null` for `pkgs.neuron` and `pkgs.neuron-mpi`. Then, in `python-packages.nix` you take `pkgs.neuron` and override it to add `python`. That way, `pkgs.neuron` is for those that want to use `neuron` without Python`, and`pkgs.pythonXXPackages.neuron` is build for the right interpreter version. We can discuss those details further in the PR.
