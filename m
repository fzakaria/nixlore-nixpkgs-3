From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gitAndTools.git-remote-hg: 0.2 -> 1.0.0
Date: Thu, 11 Apr 2019 21:54:19 +0000
Message-ID: <59332.rc274680472@nixpkgs.nixlore.dev>
In-Reply-To: <59332.patch.b353f4df1de2@nixpkgs.nixlore.dev>
References: <59332@nixpkgs.nixlore.dev> <59332.patch.b353f4df1de2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/59332#discussion_r274680472
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/version-management/git-and-tools/git-remote-hg/default.nix b/pkgs/applications/version-management/git-and-tools/git-remote-hg/default.nix
> @@ -1,33 +1,32 @@
> [...]
> -      --prefix PYTHONPATH : "$(echo ${mercurial}/lib/python*/site-packages):$(echo ${mercurial.python}/lib/python*/site-packages)${stdenv.lib.concatMapStrings (x: ":$(echo ${x}/lib/python*/site-packages)") mercurial.pythonPackages or []}"
> +      --set PYTHONPATH "$(echo ${mercurial}/lib/python*/site-packages):$(echo ${mercurial.python}/lib/python*/site-packages)${stdenv.lib.concatMapStrings (x: ":$(echo ${x}/lib/python*/site-packages)") mercurial.pythonPackages or []}"
>    '';
>  
>    meta = with stdenv.lib; {
> -    homepage = https://github.com/felipec/git-remote-hg;
> +    homepage = https://github.com/mnauw/git-remote-hg;
>      description = "Semi-official Mercurial bridge from Git project, once installed, it allows you to clone, fetch and push to and from Mercurial repositories as if they were Git ones";

Can we shorten this?
It's pretty long for `description` which is meant to be short and to the point.
