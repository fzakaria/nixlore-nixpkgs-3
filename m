From: "timokau" <timokau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/23] Sage on nixos
Date: Thu, 28 Jun 2018 19:27:03 +0000
Message-ID: <39981.rc198958292@nixpkgs.nixlore.dev>
In-Reply-To: <39981.rc198916815@nixpkgs.nixlore.dev>
References: <39981@nixpkgs.nixlore.dev> <39981.rc198916815@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39981#discussion_r198958292
X-GitHub-Login: timokau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/math/sage/sage-with-env.nix b/pkgs/applications/science/math/sage/sage-with-env.nix
> @@ -0,0 +1,129 @@
> [...]
> +    flintqs
> +    ntl
> +    ecm
> +  ];
> +
> +  # remove python prefix, replace "-" in the name by "_", apply patch_names
> +  # python2.7-some-pkg-1.0 -> some_pkg-1.0
> +  pkg_to_spkg_name = pkg: patch_names: let

Yeah I used to special-case python packages with `pname`. But since not even all python packages have that and I need to add the implementation for the regular `name` attribute anyways, that was just additional complexity. So I removed it.

I wish `pname` was universal nixpkgs policy. I once added it to a non-python package I packaged, but the reviewer didn't like it. Way cleaner to seperate name and version IMHO.

As a side note I hope that whole magic to generate the list of installed spkgs can be removed in a future version. Sages reliance on those files has been a major pain for packagers for a long time (most packaging systems don't even allow to generate the list as I did here), so there is some movement to remove it.

https://trac.sagemath.org/ticket/20382 will be a step in that direction that will be in the next sage version, although I don't think it completely makes the spkg-installed files obsolete yet.
