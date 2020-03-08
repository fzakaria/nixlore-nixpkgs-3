From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] brutespray: init at 1.6.6
Date: Sun, 08 Mar 2020 01:42:33 +0000
Message-ID: <81967.rc389326682@nixpkgs.nixlore.dev>
In-Reply-To: <81967.patch.3d6908bca193@nixpkgs.nixlore.dev>
References: <81967@nixpkgs.nixlore.dev> <81967.patch.3d6908bca193@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/81967#discussion_r389326682
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/security/medusa/default.nix b/pkgs/tools/security/medusa/default.nix
> @@ -0,0 +1,27 @@
> [...]
> +  configureFlags = [ "--enable-module-ssh=yes" ];
> +
> +  nativeBuildInputs = [ pkg-config ];
> +  buildInputs = [ freerdp openssl libssh2 ];
> +
> +  meta = with stdenv.lib; {
> +    homepage = "https://github.com/jmk-foofus/medusa";
> +    description = "Medusa is a speedy, parallel, and modular, login brute-forcer.";

Small nitpick, but descriptions should avoid referencing themselves or ending with a period. So instead of:
`Medusa is a speedy, parallel, and modular, login brute-forcer.`
We should use:
`A speedy, parallel, and modular, login brute-forcer`

See: https://nixos.org/nixpkgs/manual/#chap-meta
