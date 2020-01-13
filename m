From: "tbenst" <tbenst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: pythonPackages causes nix-shell to be impure
Date: Mon, 13 Jan 2020 16:53:29 +0000
Message-ID: <77579.c573761794@nixpkgs.nixlore.dev>
In-Reply-To: <77579@nixpkgs.nixlore.dev>
References: <77579@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/77579#issuecomment-573761794
X-GitHub-Login: tbenst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@FRidh yes I’m aware of development mode and use it regularly—it’s very useful! Here’s what the [documentation says](https://github.com/NixOS/nixpkgs/blob/master/doc/languages-frameworks/python.section.md#develop-local-package):
> If we create a shell.nix file which calls buildPythonPackage, and if src is a local source, and if the local source has a setup.py, then development mode is activated.


The behavior does not match. In the shell above I neither used `buildPythonPackage` nor set `src` to something local. Even if I had set `src` it would be relative to the `.nix` file, not `cwd` per Nix documentation.
