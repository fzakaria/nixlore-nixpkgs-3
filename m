From: "thomasjm" <thomasjm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/24] cling: init at 0.7.0
Date: Tue, 17 Nov 2020 02:53:48 +0000
Message-ID: <64319.rc524851871@nixpkgs.nixlore.dev>
In-Reply-To: <64319.rc524439795@nixpkgs.nixlore.dev>
References: <64319@nixpkgs.nixlore.dev> <64319.rc524439795@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/64319#discussion_r524851871
X-GitHub-Login: thomasjm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/interpreters/cling/default.nix b/pkgs/development/interpreters/cling/default.nix
> @@ -0,0 +1,101 @@
> [...]
> +in
> +
> +if isolate then
> +  runCommand (if standalone then "cling-standalone-isolated" else "cling-full-isolated") {
> +    buildInputs = [makeWrapper];
> +  } ''
> +    makeWrapper ${baseCling}/bin/cling $out/bin/cling \
> +      --add-flags "${clangStdenv.lib.concatStringsSep " " (callPackage ./flags.nix {cling = baseCling;})}"

The flags file has a long comment explaining that
