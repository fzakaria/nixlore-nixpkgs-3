From: "erosennin" <erosennin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gitAndTools.git-remote-hg: 0.2 -> 1.0.0
Date: Fri, 12 Apr 2019 06:04:17 +0000
Message-ID: <59332.rc274769295@nixpkgs.nixlore.dev>
In-Reply-To: <59332.rc274684514@nixpkgs.nixlore.dev>
References: <59332@nixpkgs.nixlore.dev> <59332.rc274684514@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/59332#discussion_r274769295
X-GitHub-Login: erosennin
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

> buildPython* should be able to wrap this when you put the runtime deps in propagatedBuildInputs.

This package depends on `mercurial`, which is built with `buildPythonApplication`. Will it still work?
