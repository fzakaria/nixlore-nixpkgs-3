From: "tomhesse" <tomhesse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] musivault: init at 1.16.2; nixos/musivault: init module
Date: Thu, 17 Dec 2026 16:15:53 +0000
Message-ID: <523085.rc4965208122@nixpkgs.nixlore.dev>
In-Reply-To: <523085.rc4954326925@nixpkgs.nixlore.dev>
References: <523085@nixpkgs.nixlore.dev> <523085.rc4954326925@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/523085#discussion_r4965208122
X-GitHub-Login: tomhesse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/mu/musivault/package.nix b/pkgs/by-name/mu/musivault/package.nix
> @@ -0,0 +1,85 @@
> [...]
> +    cp -r ${finalAttrs.frontend}/share/musivault/* $out/share/musivault/
> +
> +    # The backend resolves uploads and logs relative to __dirname (opt/dist/).
> +    # Symlink them to the state directory so writes go to a writable location.
> +    ln -s /var/lib/musivault/uploads $out/opt/uploads
> +    ln -s /var/lib/musivault/logs $out/opt/logs
> +
> +    makeWrapper ${nodejs_24}/bin/node $out/bin/musivault \

Resolved by dropping the pin, see the other thread; the wrapper now uses lib.getExe nodejs.
