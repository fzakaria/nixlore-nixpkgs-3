From: "ndowens" <ndowens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] renderdoc: init at version 0.34pre
Date: Thu, 16 Mar 2017 23:17:12 +0000
Message-ID: <23769.rc106553853@nixpkgs.nixlore.dev>
In-Reply-To: <23769.patch.17a6c1bc14b2@nixpkgs.nixlore.dev>
References: <23769@nixpkgs.nixlore.dev> <23769.patch.17a6c1bc14b2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/23769#discussion_r106553853
X-GitHub-Login: ndowens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/graphics/renderdoc/default.nix b/pkgs/applications/graphics/renderdoc/default.nix
> @@ -0,0 +1,54 @@
> [...]
> +    ln -s $out/bin/.bin/renderdoccmd $out/bin/renderdoccmd
> +    wrapProgram $out/bin/renderdoccmd --suffix LD_LIBRARY_PATH : $out/lib --suffix LD_LIBRARY_PATH : ${vulkan-loader}/lib
> +  '';
> +  enableParallelBuilding = true;
> +
> +  meta = with stdenv.lib; {
> +    description = "A single-frame graphics debugger";
> +    homepage = "https://renderdoc.org/";

Can remove the quotes around url
