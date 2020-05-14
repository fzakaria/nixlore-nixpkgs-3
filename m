From: "06kellyjac" <06kellyjac@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Deno: init at 1.0.0
Date: Thu, 14 May 2020 07:30:42 +0000
Message-ID: <87653.rc424926572@nixpkgs.nixlore.dev>
In-Reply-To: <87653.rc424910965@nixpkgs.nixlore.dev>
References: <87653@nixpkgs.nixlore.dev> <87653.rc424910965@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/87653#discussion_r424926572
X-GitHub-Login: 06kellyjac
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/web/deno/default.nix b/pkgs/development/web/deno/default.nix
> @@ -0,0 +1,106 @@
> [...]
> +in
> +rustPlatform.buildRustPackage rec {
> +  inherit pname version cargoSha256;
> +
> +  src = denoSrc;
> +
> +  nativeBuildInputs = [
> +    python27          # rusty_v8's download script requires python2.7

Cleaned up the explanation & added the tracking link
