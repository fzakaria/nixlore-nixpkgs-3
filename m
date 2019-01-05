From: "samueldr" <samueldr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nix-universal-prefetch: init at 0.2.0
Date: Sat, 05 Jan 2019 20:13:35 +0000
Message-ID: <53436.rc245487385@nixpkgs.nixlore.dev>
In-Reply-To: <53436.rc245485995@nixpkgs.nixlore.dev>
References: <53436@nixpkgs.nixlore.dev> <53436.rc245485995@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/53436#discussion_r245487385
X-GitHub-Login: samueldr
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

Frankly, you'd have to ask me past July, when I added `nix-top` as I copied its derivation and removed what wasn't required, while not really looking at `meta`. I must have had a brain fart when implementing that.
