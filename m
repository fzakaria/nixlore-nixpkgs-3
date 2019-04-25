From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] pythonPackages: fix missing PyPI references
Date: Thu, 25 Apr 2019 07:16:23 +0000
Message-ID: <60147.c486548692@nixpkgs.nixlore.dev>
In-Reply-To: <60147@nixpkgs.nixlore.dev>
References: <60147@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/60147#issuecomment-486548692
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The attribute name (e.g. `foo` in case of `pythonPackages.foo`) needs to be normalized. This is documented in the manual. The `pname` is typically written how it is on PyPI, but in lowercase. This is not documented. The `pname` that is passed to `fetchPyPi` needs to match to the name of the file that is downloaded. That's why it is sometimes preferred to keep the `pname` in `buildPythonPackage` all lowercase, but in `fetchPyPi` with different casing.
