From: "etu" <etu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nudoku: init at 1.0.0
Date: Mon, 22 Jul 2019 08:30:09 +0000
Message-ID: <65251.rc305727356@nixpkgs.nixlore.dev>
In-Reply-To: <65251.patch.9f163853a413@nixpkgs.nixlore.dev>
References: <65251@nixpkgs.nixlore.dev> <65251.patch.9f163853a413@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/65251#discussion_r305727356
X-GitHub-Login: etu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/nudoku/default.nix b/pkgs/games/nudoku/default.nix
> @@ -0,0 +1,32 @@
> [...]
> +  inherit buildInputs;
> +  src = fetchurl {
> +    inherit (s) url sha256;
> +  };
> +  preInstall = ''
> +    mkdir -p {share/man,bin}
> +  '';
> +  meta = {

We usually add `meta = with stdenv.lib; {` to make lines below more concise
