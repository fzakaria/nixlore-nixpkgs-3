From: "colemickens" <colemickens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.importlib-metadata: 1.3.0 -> 1.5.0
Date: Sun, 23 Feb 2020 13:15:33 +0000
Message-ID: <80893.c590067699@nixpkgs.nixlore.dev>
In-Reply-To: <80893@nixpkgs.nixlore.dev>
References: <80893@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/80893#issuecomment-590067699
X-GitHub-Login: colemickens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I hit cancel mid-request, but didn't catch it, sorry -- this should be a draft, this is a WIP...

It currently does not work, this introduces infinite recursion when building this package.

```
error: while evaluating the attribute 'drvPath' at /home/cole/code/nixpkgs-importlibmetadata/lib/customisation.nix:158:7:
while evaluating the attribute 'nativeBuildInputs' of the derivation 'python2.7-importlib-metadata-1.5.0' at /home/cole/code/nixpkgs-importlibmetadata/pkgs/development/interpreters/python/mk-python-derivation.nix:105:3:
while evaluating the attribute 'out.outPath' at /home/cole/code/nixpkgs-importlibmetadata/lib/customisation.nix:151:13:
while evaluating the attribute 'nativeBuildInputs' of the derivation 'python2.7-pyfakefs-3.7.1' at /home/cole/code/nixpkgs-importlibmetadata/pkgs/development/interpreters/python/mk-python-derivation.nix:105:3:
while evaluating the attribute 'out.outPath' at /home/cole/code/nixpkgs-importlibmetadata/lib/customisation.nix:151:13:
while evaluating the attribute 'propagatedBuildInputs' of the derivation 'python2.7-pytest-4.6.8' at /home/cole/code/nixpkgs-importlibmetadata/pkgs/development/interpreters/python/mk-python-derivation.nix:105:3:
while evaluating the attribute 'out.outPath' at /home/cole/code/nixpkgs-importlibmetadata/lib/customisation.nix:151:13:
while evaluating the attribute 'propagatedBuildInputs' of the derivation 'python2.7-pluggy-0.13.1' at /home/cole/code/nixpkgs-importlibmetadata/pkgs/development/interpreters/python/mk-python-derivation.nix:105:3:
while evaluating the attribute 'out.outPath' at /home/cole/code/nixpkgs-importlibmetadata/lib/customisation.nix:151:13:
infinite recursion encountered, at undefined position


```
