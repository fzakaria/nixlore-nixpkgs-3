From: "tomhesse" <tomhesse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] musivault: init at 1.16.2; nixos/musivault: init module
Date: Thu, 17 Dec 2026 16:14:08 +0000
Message-ID: <523085.rc4965182533@nixpkgs.nixlore.dev>
In-Reply-To: <523085.rc4954301749@nixpkgs.nixlore.dev>
References: <523085@nixpkgs.nixlore.dev> <523085.rc4954301749@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/523085#discussion_r4965182533
X-GitHub-Login: tomhesse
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

Added. The upstream backend lockfile is missing resolved/integrity for 131 of 303 packages, so the script regenerates it with npm-lockfile-fix before nix-update. It reproduces the current lockfile and hashes for 1.16.2.
