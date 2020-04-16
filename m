From: "herrwiese" <herrwiese@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] sogo: init at 4.3.2
Date: Thu, 16 Apr 2020 22:05:04 +0000
Message-ID: <79175.rc409875596@nixpkgs.nixlore.dev>
In-Reply-To: <79175.patch.73c7c489183c@nixpkgs.nixlore.dev>
References: <79175@nixpkgs.nixlore.dev> <79175.patch.73c7c489183c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/79175#discussion_r409875596
X-GitHub-Login: herrwiese
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/web-apps/sogo/default.nix b/pkgs/servers/web-apps/sogo/default.nix
> @@ -0,0 +1,76 @@
> [...]
> +    rmdir $out/sbin
> +
> +    # Make sogo find its files
> +    for bin in $out/bin/*; do
> +      wrapProgram $bin --prefix LD_LIBRARY_PATH : $out/lib/sogo --prefix GNUSTEP_CONFIG_FILE : $out/share/GNUstep/GNUstep.conf
> +    done
> +  '';
> +

For some reason I don't quite get at the moment, this also leaves an empty `nix` directory in `$out`. Dunno.
