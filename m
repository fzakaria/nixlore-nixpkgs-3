From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] dockerTools: Add `buildNixShellImage`
Date: Mon, 25 Jan 2021 23:21:17 +0000
Message-ID: <78967.rc564109871@nixpkgs.nixlore.dev>
In-Reply-To: <78967.rc564088005@nixpkgs.nixlore.dev>
References: <78967@nixpkgs.nixlore.dev> <78967.rc564088005@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/78967#discussion_r564109871
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/docker/default.nix b/pkgs/build-support/docker/default.nix
> @@ -886,4 +888,70 @@ rec {
> [...]
> +      setupPackage = runCommandNoCC "setup" {
> +        profile = ''
> +          # This mimics part of nix-shell's initialization
> +          source $stdenv/setup
> +          set +e
> +          eval "$shellHook"
> +          cd /home
> +        '' + extraInit;

Yeah I'm removing `extraInit` in the next iteration. Can also be done with just `shellHook`.

`WorkingDir` can't be configured in the current version anyways
