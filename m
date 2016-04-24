From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Python: build wheel in separate function
Date: Sun, 24 Apr 2016 12:04:28 +0000
Message-ID: <12887.c213947975@nixpkgs.nixlore.dev>
In-Reply-To: <12887@nixpkgs.nixlore.dev>
References: <12887@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/12887#issuecomment-213947975
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There is a new format that we need to take into account, Flit
https://github.com/NixOS/nixpkgs/issues/14945

The amount of packages that use Flit is still small, but if Flit becomes more popular, we definitely need a straightforward way to build such packages.

I'm thinking of the following:
- `builldSetuptoolsWheel` to build wheels like we do now.
- `buildFlitWheel` to build wheels based on the Flit format.
- `buildPythonPackage` that gets a `format ? "setuptools"` parameter for choosing the method for building the wheel. The wheel is the `buildInput` to the Python package.
- Split `buildInputs`. The new `buildInputs` is for actually building the wheel, and `checkInputs` for testing the final package.
