From: "evanwporter" <evanwporter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] sandlock: init at 0.9.3
Date: Sat, 19 Dec 2026 07:05:52 +0000
Message-ID: <603441.rc4986731022@nixpkgs.nixlore.dev>
In-Reply-To: <603441.patch.e1f9c0af5b39@nixpkgs.nixlore.dev>
References: <603441@nixpkgs.nixlore.dev> <603441.patch.e1f9c0af5b39@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/603441#discussion_r4986731022
X-GitHub-Login: evanwporter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261219070552.DA6glSbNVYc-s0onG2DQViX1fzoZcgCrpqVJKqtm0L8@z>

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

Can you use src rev instead.
