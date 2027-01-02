From: "xanderio" <xanderio@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nu-plugin-file: init at 0.28.0
Date: Sat, 02 Jan 2027 15:31:07 +0000
Message-ID: <500263.rc5123046803@nixpkgs.nixlore.dev>
In-Reply-To: <500263.patch.9e86e2718ae5@nixpkgs.nixlore.dev>
References: <500263@nixpkgs.nixlore.dev> <500263.patch.9e86e2718ae5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/500263#discussion_r5123046803
X-GitHub-Login: xanderio
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/nu/nushell/plugins/file/package.nix b/pkgs/by-name/nu/nushell/plugins/file/package.nix
> @@ -0,0 +1,35 @@
> [...]
> +  nix-update-script,
> +}:
> +
> +rustPlatform.buildRustPackage (finalAttrs: {
> +  pname = "nu_plugin_file";
> +  version = "0.28.0";
> +  strictDeps = true;
> +  __structuredAttrs = true;

Both options are already set by `buildRustPackage` and can be removed.
