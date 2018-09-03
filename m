From: "xeji" <xeji@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] prettyping: init 1.0.1
Date: Mon, 03 Sep 2018 21:51:04 +0000
Message-ID: <46008.rc214757873@nixpkgs.nixlore.dev>
In-Reply-To: <46008.patch.81fbfc7b7179@nixpkgs.nixlore.dev>
References: <46008@nixpkgs.nixlore.dev> <46008.patch.81fbfc7b7179@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46008#discussion_r214757873
X-GitHub-Login: xeji
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/prettyping/default.nix b/pkgs/tools/networking/prettyping/default.nix
> @@ -0,0 +1,25 @@
> [...]
> +    install -Dt $out/bin prettyping
> +  '';
> +
> +  meta = with lib; {
> +    homepage = https://github.com/denilsonsa/prettyping;
> +    description = "A wrapper around the standard ping tool with the objective of making the output prettier, more colorful, more compact, and easier to read";
> +    license = with licenses; [ mit ];
> +    platforms = stdenv.lib.platforms.linux;

`stdenv.lib` can be omitted, you have `with lib`; above
