From: "NeQuissimus" <NeQuissimus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] unigine-valley: init at 1.0-1
Date: Mon, 24 Oct 2016 17:03:03 +0000
Message-ID: <19813.rc84733779@nixpkgs.nixlore.dev>
In-Reply-To: <19813.patch.85e2386d3340@nixpkgs.nixlore.dev>
References: <19813@nixpkgs.nixlore.dev> <19813.patch.85e2386d3340@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/19813#discussion_r84733779
X-GitHub-Login: NeQuissimus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/graphics/unigine-valley/default.nix b/pkgs/applications/graphics/unigine-valley/default.nix
> @@ -0,0 +1,104 @@
> [...]
> +        --prefix LD_LIBRARY_PATH : /run/opengl-driver/lib:$instdir/bin:$libPath
> +    '';
> +
> +    meta = {
> +      description = "The Unigine Valley GPU benchmarking tool";
> +      homepage = "http://unigine.com/products/benchmarks/valley/";
> +      license = stdenv.lib.licenses.unfree; # see also: /nix/store/*-unigine-valley-1.0/opt/unigine/valley/documentation/License.pdf
> +      maintainers = [ stdenv.lib.maintainers.kier ]; # Kier Davis <kierdavis@gmail.com>

Since this information can be looked up in the maintainers file, I would not put the comment here
