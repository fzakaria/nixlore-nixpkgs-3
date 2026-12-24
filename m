From: "Guelakais" <Guelakais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] neutarr: init at 1.12.0
Date: Thu, 24 Dec 2026 15:10:45 +0000
Message-ID: <606896.rc5047614203@nixpkgs.nixlore.dev>
In-Reply-To: <606896.patch.b457b3ff607c@nixpkgs.nixlore.dev>
References: <606896@nixpkgs.nixlore.dev> <606896.patch.b457b3ff607c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/606896#discussion_r5047614203
X-GitHub-Login: Guelakais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261224151045.vya64aV8t0Q60Yw_dR5ZOBBXszMic3NMYtXvAgZ2dYc@z>

> diff --git a/pkgs/by-name/ne/neutarr/package.nix b/pkgs/by-name/ne/neutarr/package.nix
> @@ -0,0 +1,91 @@
> [...]
> +    makeWrapper "${python.interpreter}" "$out/bin/neutarr" \
> +      --add-flags "$appDir/main.py" \
> +      --set-default NEUTARR_VERSION "${finalAttrs.version}" \
> +      --set-default PYTHONDONTWRITEBYTECODE 1 \
> +      --set-default PYTHONUNBUFFERED 1
> +
> +    runHook postInstall
> +  '';

this package has definitly python bindings.
