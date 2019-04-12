From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gitAndTools.git-remote-hg: 0.2 -> 1.0.0
Date: Fri, 12 Apr 2019 20:12:18 +0000
Message-ID: <59332.rc275048678@nixpkgs.nixlore.dev>
In-Reply-To: <59332.rc274684514@nixpkgs.nixlore.dev>
References: <59332@nixpkgs.nixlore.dev> <59332.rc274684514@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/59332#discussion_r275048678
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/version-management/git-and-tools/git-remote-hg/default.nix b/pkgs/applications/version-management/git-and-tools/git-remote-hg/default.nix
> @@ -22,7 +22,7 @@ stdenv.mkDerivation rec {
>  
>    postInstall = ''
>      wrapProgram $out/bin/git-remote-hg \
> -      --prefix PYTHONPATH : "$(echo ${mercurial}/lib/python*/site-packages):$(echo ${mercurial.python}/lib/python*/site-packages)${stdenv.lib.concatMapStrings (x: ":$(echo ${x}/lib/python*/site-packages)") mercurial.pythonPackages or []}"
> +      --set PYTHONPATH "$(echo ${mercurial}/lib/python*/site-packages):$(echo ${mercurial.python}/lib/python*/site-packages)${stdenv.lib.concatMapStrings (x: ":$(echo ${x}/lib/python*/site-packages)") mercurial.pythonPackages or []}"

> The problem is, `setup.py` is currently broken, because [it tries to fetch the version from a git tag](https://github.com/mnauw/git-remote-hg/blob/f050de1bcc3f37f5572035a63c85aba60f7b9088/setup.py#L9) and fails. We can patch it though.

Yeah they're many packages that take a much better approach that they could have used as an example. Patching and submitting it upstream would be preferred. 

But if it's too much of a hassle, you can use `format = "other";` and just use the `Makefile` as normally.

> https://nixos.org/nixpkgs/manual/#python  9.14.2.2.1.1. buildPythonPackage parameters


> This package depends on mercurial, which is built with buildPythonApplication. Will it still work?

Think so.
