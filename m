From: "toastal" <toastal@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] htp: init at 1.19
Date: Tue, 29 Dec 2026 06:28:24 +0000
Message-ID: <608082.rc5082665733@nixpkgs.nixlore.dev>
In-Reply-To: <608082.patch.894254a64cef@nixpkgs.nixlore.dev>
References: <608082@nixpkgs.nixlore.dev> <608082.patch.894254a64cef@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608082#discussion_r5082665733
X-GitHub-Login: toastal
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ht/htp/package.nix b/pkgs/by-name/ht/htp/package.nix
> @@ -0,0 +1,54 @@
> [...]
> +  runCommand,
> +}:
> +
> +stdenv.mkDerivation (finalAttrs: {
> +  pname = "htp";
> +  version = "1.19";
> +
> +  src = fetchurl {

`fetchzip` might be better IMO in case SourceForge changes their compression settings. This happened once with Microsoft GitHub & everything broke.
