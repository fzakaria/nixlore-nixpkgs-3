From: "vyp" <vyp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] add pythonPackages.root_numpy, bump python2Packages.rootpy
Date: Wed, 25 Oct 2017 10:39:48 +0000
Message-ID: <30780.rc146817948@nixpkgs.nixlore.dev>
In-Reply-To: <30780.patch.a3bc5d6ae65a@nixpkgs.nixlore.dev>
References: <30780@nixpkgs.nixlore.dev> <30780.patch.a3bc5d6ae65a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/30780#discussion_r146817948
X-GitHub-Login: vyp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/rootpy/default.nix b/pkgs/development/python-modules/rootpy/default.nix
> @@ -0,0 +1,23 @@
> [...]
> +
> +  disabled = isPy3k;
> +
> +  propagatedBuildInputs = [ matplotlib numpy root root_numpy tables ];
> +
> +  meta = with lib; {
> +    homepage = http://www.rootpy.org;
> +    license = licenses.gpl3;

Where did you get this? https://github.com/rootpy/rootpy/blob/1.0.1/LICENSE is bsd3.
