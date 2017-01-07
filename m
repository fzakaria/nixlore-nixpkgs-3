From: "RonnyPfannschmidt" <RonnyPfannschmidt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Python: do not use pip to install wheels in buildPythonPackage
Date: Sat, 07 Jan 2017 16:42:42 +0000
Message-ID: <21736.c271094427@nixpkgs.nixlore.dev>
In-Reply-To: <21736@nixpkgs.nixlore.dev>
References: <21736@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/21736#issuecomment-271094427
X-GitHub-Login: RonnyPfannschmidt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

for 1. i would expect no network action possible while building the environment (in order to stay reasonably close to the real env)

as for installing python packages, it i believe it should be much saver to have a wheel as a output, and use that to generate a target folder

unfortunately im not sure how to prototype such a pip-free builder - there would be a need for a stage1 set of setuptools/wheel packages to bootstrap setuptools/wheel wheels and go with the rest
