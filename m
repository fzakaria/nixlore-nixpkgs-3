From: "prusnak" <prusnak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Deno: init at 1.0.0
Date: Tue, 12 May 2020 17:58:55 +0000
Message-ID: <87653.rc423927738@nixpkgs.nixlore.dev>
In-Reply-To: <87653.patch.409a1f074e16@nixpkgs.nixlore.dev>
References: <87653@nixpkgs.nixlore.dev> <87653.patch.409a1f074e16@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/87653#discussion_r423927738
X-GitHub-Login: prusnak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/web/deno/default.nix b/pkgs/development/web/deno/default.nix
> @@ -0,0 +1,59 @@
> +{ stdenv, fetchurl, fetchFromGitHub, rustPlatform, python27 }:
> +
> +let
> +  arch = if stdenv.isDarwin then "x86_64-apple-darwin" else "x86_64-unknown-linux-gnu";

Can we add `aarch64-unknown-linux-gnu` here?
