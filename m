From: "gs-101" <gs-101@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] omnidiff: init at 0.8.0
Date: Sun, 27 Dec 2026 11:09:52 +0000
Message-ID: <581923.rc5065933533@nixpkgs.nixlore.dev>
In-Reply-To: <581923.rc5048498902@nixpkgs.nixlore.dev>
References: <581923@nixpkgs.nixlore.dev> <581923.rc5048498902@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/581923#discussion_r5065933533
X-GitHub-Login: gs-101
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/om/omnidiff/package.nix b/pkgs/by-name/om/omnidiff/package.nix
> @@ -0,0 +1,62 @@
> [...]
> +  meta = {
> +    description = "Content-aware diff tool";
> +    homepage = "https://ivankovic.github.io/omnidiff/";
> +    changelog = "https://github.com/ivankovic/omnidiff/blob/${finalAttrs.src.tag}/CHANGELOG.md";
> +    license = lib.licenses.agpl3Only;
> +    maintainers = with lib.maintainers; [ gs-101 ];
> +    mainProgram = "omnidiff";
> +    platforms = lib.platforms.linux ++ lib.platforms.windows;

Ok, I tried really hard to build this on a Darwin device by using [nixpkgs-review-gha](https://github.com/Defelo/nixpkgs-review-gha) but builds keep failing because GitHub's aarch64-darwin machines are at full capacity.

I'm sorry, but I'll have to just assume this builds on Darwin.
