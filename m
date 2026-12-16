From: "keenanweaver" <keenanweaver@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] musivault: init at 1.16.2; nixos/musivault: init module
Date: Wed, 16 Dec 2026 22:37:16 +0000
Message-ID: <523085.rc4954301749@nixpkgs.nixlore.dev>
In-Reply-To: <523085.patch.4196a7edbe83@nixpkgs.nixlore.dev>
References: <523085@nixpkgs.nixlore.dev> <523085.patch.4196a7edbe83@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/523085#discussion_r4954301749
X-GitHub-Login: keenanweaver
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261216223716.ZZlswcjgTCktp_1wKNAfvOapMM082tcoORI4xK8B_h8@z>

> diff --git a/pkgs/by-name/mu/musivault/package.nix b/pkgs/by-name/mu/musivault/package.nix
> @@ -0,0 +1,85 @@
> [...]
> +    makeWrapper ${nodejs_24}/bin/node $out/bin/musivault \
> +      --add-flags "$out/opt/dist/server.js" \
> +      --set NODE_ENV production
> +
> +    runHook postInstall
> +  '';
> +
> +  passthru = {

Please consider adding a `passthru.updateScript`
