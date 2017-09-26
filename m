From: "makefu" <makefu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] oslo-config: fix build
Date: Tue, 26 Sep 2017 20:38:06 +0000
Message-ID: <29602.rc141176982@nixpkgs.nixlore.dev>
In-Reply-To: <29602.rc141113508@nixpkgs.nixlore.dev>
References: <29602@nixpkgs.nixlore.dev> <29602.rc141113508@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/29602#discussion_r141176982
X-GitHub-Login: makefu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
> @@ -7333,6 +7350,9 @@ in {
>        webtest
>        zope_component
>        zope_interface
> +      plaster
> +      plaster-pastedeploy
> +      hupper

You are right, they should be included in the propagated buildinputs.  ... should i prepare a PR or can this be done with a direct commit?

Adding hupper and plaster should fix all packages the update broke
