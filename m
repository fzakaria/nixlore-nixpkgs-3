From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fasttext: 0.2.0 -> 0.9.1
Date: Thu, 11 Jul 2019 21:15:42 +0000
Message-ID: <64639.r260958803@nixpkgs.nixlore.dev>
In-Reply-To: <64639@nixpkgs.nixlore.dev>
References: <64639@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/64639#pullrequestreview-260958803
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

since this looks like a repeat of your library, I think you could use `toPythonApplication` from the other derivation.

in pkgs/top-level/all-packages.nix
```
fasttext = callPackage ../applications/science/machine-learning/fasttext { };
```
to
```
fasttext = python3.pkgs.toPythonApplication python3.pkgs.fasttext;
```
or something similar, i might be off by a little in terms of syntax.

EDIT:
nevermind, looked at the file. They are in the same repo, but they are completely different builds.
