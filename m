From: "prusnak" <prusnak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Deno: init at 1.0.0
Date: Thu, 14 May 2020 06:58:19 +0000
Message-ID: <87653.rc424910965@nixpkgs.nixlore.dev>
In-Reply-To: <87653.patch.409a1f074e16@nixpkgs.nixlore.dev>
References: <87653@nixpkgs.nixlore.dev> <87653.patch.409a1f074e16@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/87653#discussion_r424910965
X-GitHub-Login: prusnak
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

Maybe add a link to https://bugs.chromium.org/p/chromium/issues/detail?id=942720 which is the reason why Python 2.7 needs to be used. It will indicate a packager this can be changed once the issue is closed.
