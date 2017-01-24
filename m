From: "peterhoeg" <peterhoeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ansible2: 2.2.0.0 -> 2.2.1.0
Date: Tue, 24 Jan 2017 10:21:01 +0000
Message-ID: <22056.c274763909@nixpkgs.nixlore.dev>
In-Reply-To: <22056@nixpkgs.nixlore.dev>
References: <22056@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/22056#issuecomment-274763909
X-GitHub-Login: peterhoeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Exactly, so it is used as a library. I think that was also the reason why I put ansible in python-packages.nix, or at least, called it via python-packages.nix.

Fair enough. Maybe we should have a standard rule for this (further to @jgeerds comment) documented in the manual. My take on the current situation is:

If a piece of python software is mainly invoked on its own, it should go into its own file and be referenced from from ```all-packages.nix``` and use ```buildPythonApplication``` using a preferred python version (```python2Packages``` vs ```python3Packages```).

If instead it is primarily used as a dependency for another piece of python software, it should go into ```python-packages.nix``` and use ```buildPythonPackage``` to allow use with multiple python versions.

Everybody in agreement?
