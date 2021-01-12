From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] whitebophir: init at 1.7.0 (package and service)
Date: Tue, 12 Jan 2021 20:59:36 +0000
Message-ID: <85842.rc556090908@nixpkgs.nixlore.dev>
In-Reply-To: <85842.patch.deb9c1d027e8@nixpkgs.nixlore.dev>
References: <85842@nixpkgs.nixlore.dev> <85842.patch.deb9c1d027e8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85842#discussion_r556090908
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/web-apps/whitebophir/default.nix b/pkgs/servers/web-apps/whitebophir/default.nix
> @@ -0,0 +1,60 @@
> [...]
> +  combined = whitebophir.override {
> +    postInstall = ''
> +      out_whitebophir=$out/lib/node_modules/whitebophir
> +
> +      # add executable
> +      mkdir $out/bin
> +      cat <<EOF > $out/bin/whitebophir
> +      #!${stdenv.shell}

Use `runtimeShell` instead (needs to be added to the arguments at the top). `stdenv.shell` is a build-time shell, which for cross compilation doesn't work on the host it ends up on.
