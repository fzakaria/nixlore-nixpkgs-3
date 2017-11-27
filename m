From: "pbogdan" <pbogdan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] drip: init at 0.2.4
Date: Mon, 27 Nov 2017 20:29:24 +0000
Message-ID: <32120.rc153313585@nixpkgs.nixlore.dev>
In-Reply-To: <32120.patch.6f52bf806328@nixpkgs.nixlore.dev>
References: <32120@nixpkgs.nixlore.dev> <32120.patch.6f52bf806328@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/32120#discussion_r153313585
X-GitHub-Login: pbogdan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/drip/default.nix b/pkgs/development/tools/drip/default.nix
> @@ -0,0 +1,36 @@
> [...]
> +    $out/bin/drip version
> +  '';
> +
> +  phases = [ "unpackPhase" "patchPhase" "buildPhase" ];
> +
> +  meta = with stdenv.lib; {
> +    description = "a launcher for the Java Virtual Machine intended to be a drop-in replacement for the java command, only faster";
> +    license = licenses.epl;

This should be `licenses.epl10`, `epl` attribute doesn't exist and I suspect is what made the check fail.
