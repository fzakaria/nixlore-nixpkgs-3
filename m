From: "fpletz" <fpletz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Added package for dehydrated.
Date: Tue, 18 Oct 2016 16:55:04 +0000
Message-ID: <19651.rc83900459@nixpkgs.nixlore.dev>
In-Reply-To: <19651.patch.b73c036314de@nixpkgs.nixlore.dev>
References: <19651@nixpkgs.nixlore.dev> <19651.patch.b73c036314de@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/19651#discussion_r83900459
X-GitHub-Login: fpletz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/admin/dehydrated/default.nix b/pkgs/tools/admin/dehydrated/default.nix
> @@ -0,0 +1,27 @@
> [...]
> +    cp -a docs $out/
> +    cp -a CHANGELOG $out/
> +    wrapProgram "$out/bin/dehydrated" --prefix PATH : "${stdenv.lib.makeBinPath [ curl openssl ]}"
> +    '';
> +
> +  meta = with stdenv.lib; {
> +    inherit (src.meta) homepage;
> +    description = "This is a client for signing certificates with an ACME-server (currently only provided by letsencrypt) implemented as a relatively simple bash-script.";

The description should only be a few words describing the package, not a full sentence with a dot.

What about `description = "letsencrypt/acme client implemented as a shell-script";`?
