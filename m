From: "vyp" <vyp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] trac: init at 1.4
Date: Sat, 02 Nov 2019 08:28:58 +0000
Message-ID: <72455.rc341803329@nixpkgs.nixlore.dev>
In-Reply-To: <72455.rc341787414@nixpkgs.nixlore.dev>
References: <72455@nixpkgs.nixlore.dev> <72455.rc341787414@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/72455#discussion_r341803329
X-GitHub-Login: vyp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/trac/default.nix b/pkgs/tools/misc/trac/default.nix
> @@ -0,0 +1,52 @@
> [...]
> +    git
> +    setuptools
> +  ];
> +
> +  meta = with lib; {
> +    description = "Integrated SCM, wiki, issue tracker and project environment";
> +    homepage = "https://trac.edgewall.org/";
> +    license = licenses.bsd2;

Indeed, it's a bit confusing, BSD License 2 = 3-Clause BSD License = [`licenses.bsd3`](https://github.com/NixOS/nixpkgs/blob/47bd85469fbd507c12d8ec7f9650ab6dcbd8c274/lib/licenses.nix#L98) in nixpkgs.

`licenses.bsd2` is the 2-Clause BSD License, which is the next license down on your wikipedia link. Or in other words, `licenses.bsd2` != BSD License 2, which is the source of confusion. :sweat_smile:
