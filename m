From: "erosennin" <erosennin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gitAndTools.git-remote-hg: 0.2 -> 1.0.0
Date: Fri, 12 Apr 2019 05:38:49 +0000
Message-ID: <59332.rc274765064@nixpkgs.nixlore.dev>
In-Reply-To: <59332.rc274680227@nixpkgs.nixlore.dev>
References: <59332@nixpkgs.nixlore.dev> <59332.rc274680227@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/59332#discussion_r274765064
X-GitHub-Login: erosennin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/version-management/git-and-tools/git-remote-hg/default.nix b/pkgs/applications/version-management/git-and-tools/git-remote-hg/default.nix
> @@ -1,33 +1,32 @@
> [...]
>      wrapProgram $out/bin/git-remote-hg \
> -      --prefix PYTHONPATH : "$(echo ${mercurial}/lib/python*/site-packages):$(echo ${mercurial.python}/lib/python*/site-packages)${stdenv.lib.concatMapStrings (x: ":$(echo ${x}/lib/python*/site-packages)") mercurial.pythonPackages or []}"
> +      --set PYTHONPATH "$(echo ${mercurial}/lib/python*/site-packages):$(echo ${mercurial.python}/lib/python*/site-packages)${stdenv.lib.concatMapStrings (x: ":$(echo ${x}/lib/python*/site-packages)") mercurial.pythonPackages or []}"
>    '';
>  
>    meta = with stdenv.lib; {
> -    homepage = https://github.com/felipec/git-remote-hg;
> +    homepage = https://github.com/mnauw/git-remote-hg;

The original repo is [mnauw/git-remote-hg](https://github.com/mnauw/git-remote-hg). Looks like it has been dormant for a while, so a couple of forks appeared, but now it seems to be active again. [Debian uses it, too.](https://salsa.debian.org/debian/git-remote-hg/blob/master/setup.py#L45)
