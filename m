From: "colemickens" <colemickens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Package `azure-cli` (aka, the new python one)
Date: Mon, 07 May 2018 06:06:20 +0000
Message-ID: <40073@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/40073
X-GitHub-Login: colemickens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is a tracking issue for packaging `azure-cli` for NixOS.

Notes:
* It's available on PyPi, but installing via PyPi is not supported. I'm not a python guy, so I don't know how normal this is, but the published packages don't depend on specific versions. The only way to get a full understanding of what packages are needed at a point in time is to load a docker container (hope that it's... working...) and then `pip freeze` the requirements out.
* I'm trying to generate an overlay with `pypi2nix`, but I can't because the latest `azure-cli` seems to require pip10.
* I'm also trying ot package an older version of `azure-cli` with `pypi2nix` but am having other troubles, as some older versions of the CLI use packages that do not have full source dist packages available on PyPi, so `pypi2nix` fails.

I'm open to any tips or suggestions. Or at least someone confirming that an overlay might be the right approach here. (We're talking about a large number of pypi packages that are needed to put together the CLI... 129 to be precise)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/40073
