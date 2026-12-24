From: "gs-101" <gs-101@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] omnidiff: init at 0.8.0
Date: Thu, 24 Dec 2026 17:08:34 +0000
Message-ID: <581923.rc5048557725@nixpkgs.nixlore.dev>
In-Reply-To: <581923.rc5048498902@nixpkgs.nixlore.dev>
References: <581923@nixpkgs.nixlore.dev> <581923.rc5048498902@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/581923#discussion_r5048557725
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

Sorry, this was carried from the upstream package. But since it has Darwin builds and a Homebrew package I'll remove it. One issue is that I don't really have a Darwin machine to test this.
