From: "keenanweaver" <keenanweaver@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] musivault: init at 1.16.2; nixos/musivault: init module
Date: Thu, 17 Dec 2026 17:38:52 +0000
Message-ID: <523085.rc4966439019@nixpkgs.nixlore.dev>
In-Reply-To: <523085.rc4954301749@nixpkgs.nixlore.dev>
References: <523085@nixpkgs.nixlore.dev> <523085.rc4954301749@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/523085#discussion_r4966439019
X-GitHub-Login: keenanweaver
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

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

Thanks for the effort here. Can you try testing with `passthru.updateScript = nix-update-script { };` to see if that works on its own? Ideally we don't have a vendored update script.
