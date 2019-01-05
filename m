From: "bhipple" <bhipple@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nix-universal-prefetch: init at 0.2.0
Date: Sat, 05 Jan 2019 19:22:21 +0000
Message-ID: <53436.rc245485995@nixpkgs.nixlore.dev>
In-Reply-To: <53436.patch.b371be5298d6@nixpkgs.nixlore.dev>
References: <53436@nixpkgs.nixlore.dev> <53436.patch.b371be5298d6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/53436#discussion_r245485995
X-GitHub-Login: bhipple
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/package-management/nix-universal-prefetch/default.nix b/pkgs/tools/package-management/nix-universal-prefetch/default.nix
> @@ -0,0 +1,33 @@
> [...]
> +
> +  meta = with stdenv.lib; {
> +    description = "Uses nixpkgs fetchers to figure out hashes";
> +    homepage = https://github.com/samueldr/nix-universal-prefetch;
> +    license = licenses.mit;
> +    maintainers = with maintainers; [ samueldr ];
> +    platforms = platforms.linux ++ platforms.darwin;
> +    inherit version;

Out of curiosity, why put the `version` in the `meta`?  It's already an attribute on the derivation.
