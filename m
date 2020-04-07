From: "JeffLabonte" <JeffLabonte@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] beluga: 20180403 -> unstable-2020-03-11
Date: Tue, 07 Apr 2020 02:42:55 +0000
Message-ID: <84535.rc404503446@nixpkgs.nixlore.dev>
In-Reply-To: <84535.patch.261d7c2f665a@nixpkgs.nixlore.dev>
References: <84535@nixpkgs.nixlore.dev> <84535.patch.261d7c2f665a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/84535#discussion_r404503446
X-GitHub-Login: JeffLabonte
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/ocaml-modules/dune-build-info/default.nix b/pkgs/development/ocaml-modules/dune-build-info/default.nix
> @@ -0,0 +1,17 @@
> [...]
> +  useDune2 = true;
> +
> +  dontAddPrefix = true;
> +
> +  meta = with lib; {
> +    inherit (dune_2.meta) homepage;
> +    description = "Embed build information inside executables";
> +    maintainers = [ maintainers.bcdarwin ];

You could write  `with maintainers; [ bcdarwin ];
