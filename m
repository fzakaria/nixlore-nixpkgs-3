From: "vbgl" <vbgl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] coqPackages.math-classes: init at 2016-06-08
Date: Fri, 27 Jan 2017 11:23:14 +0000
Message-ID: <22149.c275644661@nixpkgs.nixlore.dev>
In-Reply-To: <22149@nixpkgs.nixlore.dev>
References: <22149@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/22149#issuecomment-275644661
X-GitHub-Login: vbgl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Merged in d486fb053b3f148e5989d6cd3e07a69eaf75d0bf. Thanks.

I’ve done the following amendments to your commit: use `coq` as a variable name instead of `coq_8_5` (they are aliased in the calling context), state the version in the package name (the same version string that you put in the commit message), clean the `installPhase` so that it relies on upstream `makefile` instead of custom commands, and consistently use `math-classes` for the directory, attribute, and package names.

Concerning your question, the `COQPATH` environment variable should be automatically set so long you have `coq` in your `shell.nix` `buildInputs`.
