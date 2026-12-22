From: "congwang-mk" <congwang-mk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] sandlock: init at 0.9.3
Date: Tue, 22 Dec 2026 00:14:40 +0000
Message-ID: <603441.rc5009800782@nixpkgs.nixlore.dev>
In-Reply-To: <603441.rc4986731022@nixpkgs.nixlore.dev>
References: <603441@nixpkgs.nixlore.dev> <603441.rc4986731022@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/603441#discussion_r5009800782
X-GitHub-Login: congwang-mk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sa/sandlock/package.nix b/pkgs/by-name/sa/sandlock/package.nix
> @@ -0,0 +1,65 @@
> [...]
> +  doInstallCheck = true;
> +
> +  passthru.updateScript = nix-update-script { };
> +
> +  meta = {
> +    description = "Unprivileged lightweight process sandbox using Landlock and seccomp";
> +    homepage = "https://github.com/multikernel/sandlock";
> +    changelog = "https://github.com/multikernel/sandlock/releases/tag/v${finalAttrs.version}";

Done, but with src.tag instead of src.rev. Since the package sets tag, src.rev evaluates to refs/tags/v0.9.3, and that release URL only shows the bare tag page without the release notes.
