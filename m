From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: maintainers/scripts/update-python-libraries: cannot update babelgladeextractor
Date: Fri, 07 Feb 2020 03:53:19 +0000
Message-ID: <79411.c583222506@nixpkgs.nixlore.dev>
In-Reply-To: <79411@nixpkgs.nixlore.dev>
References: <79411@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/79411#issuecomment-583222506
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It appears to be caused by the confusion between `pname` from the `buildPythonPackage`:

https://github.com/NixOS/nixpkgs/blob/78956495de9930857962467b50de066e98eeb10b/pkgs/development/python-modules/babelgladeextractor/default.nix#L10

and `fetchPypi`:

https://github.com/NixOS/nixpkgs/blob/78956495de9930857962467b50de066e98eeb10b/pkgs/development/python-modules/babelgladeextractor/default.nix#L14
