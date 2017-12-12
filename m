From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: pythonPackages."check-manifest": How to wrap it properly?
Date: Tue, 12 Dec 2017 15:20:41 +0000
Message-ID: <32589.c351082822@nixpkgs.nixlore.dev>
In-Reply-To: <32589@nixpkgs.nixlore.dev>
References: <32589@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/32589#issuecomment-351082822
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- Modules need to be patched to include references like absolute paths or fixed environment variables.
- Executables can instead be wrapped as that is often more convenient (although e.g. wrapPythonProgrmas does both patching and wrapping).

In this case the best solution is to replace `python setup.py sdist` with `${python.interpreter} setup.py sdist`, either with `substituteInPlace` or a proper patch file.
