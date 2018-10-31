From: "symphorien" <symphorien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nativeBuildInputs gives non native dependencies when used with overrides in all-packages.nix
Date: Wed, 31 Oct 2018 18:44:14 +0000
Message-ID: <49526.c434803032@nixpkgs.nixlore.dev>
In-Reply-To: <49526@nixpkgs.nixlore.dev>
References: <49526@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/49526#issuecomment-434803032
X-GitHub-Login: symphorien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

My point is:
if you move python to nativeBuildInputs here 
https://github.com/NixOS/nixpkgs/blob/06fb0253afabb8cc7dc85db742e2de94a4d68ca0/pkgs/development/libraries/talloc/default.nix#L14
and then build pkgsCross.whatever.talloc, python will have the wrong architecture.
If you remove `python = python2` here
https://github.com/NixOS/nixpkgs/blob/06fb0253afabb8cc7dc85db742e2de94a4d68ca0/pkgs/top-level/all-packages.nix#L12201
then splicing is done correctly and python can be run when building talloc.
So the minimal working example above is a symptom of a real problem.
