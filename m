From: "grahamc" <grahamc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] remind: fix tkremind
Date: Sat, 22 Oct 2016 11:37:44 +0000
Message-ID: <19654.rc84575472@nixpkgs.nixlore.dev>
In-Reply-To: <19654.patch.b5417b3e7720@nixpkgs.nixlore.dev>
References: <19654@nixpkgs.nixlore.dev> <19654.patch.b5417b3e7720@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/19654#discussion_r84575472
X-GitHub-Login: grahamc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/remind/default.nix b/pkgs/tools/misc/remind/default.nix
> @@ -1,12 +1,33 @@
> [...]
> +  tclLibPaths = stdenv.lib.concatStringsSep " "
> +    (map (p: "${p}/lib/${p.libPrefix}") tclLibraries);
> +
> +  buildInputs = [ makeWrapper ];
> +  propagatedBuildInputs = tclLibraries;
> +
> +  postPatch = ''
> +    substituteInPlace scripts/tkremind --replace "exec wish" "exec ${tk}/bin/wish"

Should this substituteInPlace be run if tk is null?
