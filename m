From: "prusnak" <prusnak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] inkscape: 0.92.5 -> 1.0
Date: Sun, 19 Jul 2020 11:12:05 +0000
Message-ID: <85169.rc456895156@nixpkgs.nixlore.dev>
In-Reply-To: <85169.rc456841954@nixpkgs.nixlore.dev>
References: <85169@nixpkgs.nixlore.dev> <85169.rc456841954@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85169#discussion_r456895156
X-GitHub-Login: prusnak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/graphics/inkscape/0.x.nix b/pkgs/applications/graphics/inkscape/0.x.nix
> @@ -0,0 +1,133 @@
> [...]
> +  # Make sure PyXML modules can be found at run-time.
> +  postInstall = stdenv.lib.optionalString stdenv.isDarwin ''
> +    install_name_tool -change $out/lib/libinkscape_base.dylib $out/lib/inkscape/libinkscape_base.dylib $out/bin/inkscape
> +    install_name_tool -change $out/lib/libinkscape_base.dylib $out/lib/inkscape/libinkscape_base.dylib $out/bin/inkview
> +  '';
> +
> +  meta = with stdenv.lib; {
> +    description = "Vector graphics editor";

Addressed in 7eb4a0ae274c193c4b7be629f602e5781100d9d1 - changed the wording to "Legacy version of vector graphics editor"
