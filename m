From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Python distutils needs patching for `bdist_rpm` to work
Date: Tue, 14 Apr 2020 23:30:47 +0000
Message-ID: <85204.c613731072@nixpkgs.nixlore.dev>
In-Reply-To: <85204@nixpkgs.nixlore.dev>
References: <85204@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/85204#issuecomment-613731072
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Thus, for bootstrapping (see `python3Minimal`) that `hasDistutilsCxxPatch` needs to be disabled.

Looks like this is not set by any explicit condition:
https://github.com/NixOS/nixpkgs/blob/e50c67ad7eefa8e77436fbd0366b69638b1c8713/pkgs/development/interpreters/python/cpython/default.nix#L67
Should we add a function argument like `isMinimal` to communicate this?

> Do you maybe have a hint on why my try on fixing this via: knedlsepp@c4211db
fails during evaluation with

@knedlsepp You may need to either check for whether you are in bootstrap or just put the patch in git.
