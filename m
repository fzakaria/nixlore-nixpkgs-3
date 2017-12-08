From: "datakurre" <datakurre@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: python: python.withPackages interpreter cannot import setuptools
Date: Fri, 08 Dec 2017 02:26:21 +0000
Message-ID: <32431.c350154322@nixpkgs.nixlore.dev>
In-Reply-To: <32431@nixpkgs.nixlore.dev>
References: <32431@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/32431#issuecomment-350154322
X-GitHub-Login: datakurre
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It seems that requiredPythonModules filters setuptools, because it's built without buildPythonPackage:

```
nix-repl> with import ./nixpkgs {}; pythonPackages.hasPythonModule pythonPackages.setuptools
false
```
