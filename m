From: "mmahut" <mmahut@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mkgmap: init at 4289
Date: Tue, 27 Aug 2019 14:21:15 +0000
Message-ID: <67560.rc318109454@nixpkgs.nixlore.dev>
In-Reply-To: <67560.patch.98a283af558a@nixpkgs.nixlore.dev>
References: <67560@nixpkgs.nixlore.dev> <67560.patch.98a283af558a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/67560#discussion_r318109454
X-GitHub-Login: mmahut
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/mkgmap/default.nix b/pkgs/applications/misc/mkgmap/default.nix
> @@ -0,0 +1,57 @@
> [...]
> +    cp -r lib/ $out/share/java/mkgmap/
> +    makeWrapper ${jre}/bin/java $out/bin/mkgmap \
> +      --add-flags "-jar $out/share/java/mkgmap/mkgmap.jar"
> +  '';
> +
> +  meta = with stdenv.lib; {
> +    description = "Create maps for Garmin GPS devices from OpenStreetMap (OSM) data";
> +    homepage = http://www.mkgmap.org.uk;

While rebasing, feel free to add quotes here.
