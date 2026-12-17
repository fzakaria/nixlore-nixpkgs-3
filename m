From: "tomhesse" <tomhesse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] musivault: init at 1.16.2; nixos/musivault: init module
Date: Thu, 17 Dec 2026 19:18:18 +0000
Message-ID: <523085.rc4967759956@nixpkgs.nixlore.dev>
In-Reply-To: <523085.rc4954301749@nixpkgs.nixlore.dev>
References: <523085@nixpkgs.nixlore.dev> <523085.rc4954301749@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/523085#discussion_r4967759956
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

I tried it: nix-update-script alone doesn't work yet. Upstream's backend/package-lock.json lacks resolved/integrity for 131 of 303 packages, so fetchNpmDeps skips them and the offline npm ci fails with ENOTCACHED (importNpmLock has the same problem, it needs integrity). The vendored, fixed lockfile is what keeps the build working, and nix-update can't regenerate it.

The upstream fix is open: Jeanball/Musivault#91. Once it's in a release, I'll drop the vendored lockfile and update.sh and switch to nix-update-script { extraArgs = [ "--subpackage" "backend" "--subpackage" "frontend" ]; }. I tested that this updates both npm hashes once they're defined in backend.nix/frontend.nix.
