From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] dockerTools: Add `buildNixShellImage`
Date: Mon, 25 Jan 2021 22:30:40 +0000
Message-ID: <78967.rc564088005@nixpkgs.nixlore.dev>
In-Reply-To: <78967.patch.1d8ecd8c6925@nixpkgs.nixlore.dev>
References: <78967@nixpkgs.nixlore.dev> <78967.patch.1d8ecd8c6925@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/78967#discussion_r564088005
X-GitHub-Login: roberth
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

`extraInit` seems like a rather arbitrary term that doesn't have a well-understood purpose. Can't we remove it and rely on the user extending `shellHook` beforehand, or setting an appropriate `Cmd`?

`cd /home` breaks the `WorkingDir` config item.
