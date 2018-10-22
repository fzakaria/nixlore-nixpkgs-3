From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sourcetrail: init at 2018.3.55
Date: Mon, 22 Oct 2018 21:02:28 +0000
Message-ID: <47594.rc227137257@nixpkgs.nixlore.dev>
In-Reply-To: <47594.patch.444ce2dbdf99@nixpkgs.nixlore.dev>
References: <47594@nixpkgs.nixlore.dev> <47594.patch.444ce2dbdf99@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47594#discussion_r227137257
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/sourcetrail/default.nix b/pkgs/development/tools/sourcetrail/default.nix
> @@ -0,0 +1,68 @@
> [...]
> +    rm $out/opt/lib/platforms/{libqeglfs.so,libqwebgl.so}
> +    ln -s ${openssl}/lib/libssl.so $out/opt/lib/libssl.so
> +
> +    substituteInPlace \
> +      $out/share/applications/sourcetrail.desktop \
> +      --replace /usr/bin/ $out/bin/
> +
> +    cat <<EOF > $out/bin/sourcetrail

The variables here are expanded at build time: The wrapper currently contains `/homeless-shelter` instead of `$HOME`.
