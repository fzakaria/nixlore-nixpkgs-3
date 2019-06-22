From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] wordpress: create module to replace the httpd subservice
Date: Sat, 22 Jun 2019 10:44:44 +0000
Message-ID: <62175.rc296441955@nixpkgs.nixlore.dev>
In-Reply-To: <62175.patch.aa05aad47029@nixpkgs.nixlore.dev>
References: <62175@nixpkgs.nixlore.dev> <62175.patch.aa05aad47029@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/62175#discussion_r296441955
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/wordpress.nix b/nixos/modules/services/web-apps/wordpress.nix
> @@ -0,0 +1,363 @@
> [...]
> +        };
> +
> +        plugins = mkOption {
> +          type = types.listOf types.path;
> +          default = [];
> +          description = ''
> +            List of path(s) to respective plugin(s) which are copied from the 'plugins' directory.
> +            Note: These plugins need to be packaged before use, see example.

There's a fancy `<note><para>These plugins ... </para></note>` attribute you can use here, same for note in `themes`.
