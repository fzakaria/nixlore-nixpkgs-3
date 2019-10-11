From: "mmahut" <mmahut@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] argbash: init at 2.8.1
Date: Fri, 11 Oct 2019 08:27:12 +0000
Message-ID: <70489.rc333880965@nixpkgs.nixlore.dev>
In-Reply-To: <70489.rc333683267@nixpkgs.nixlore.dev>
References: <70489@nixpkgs.nixlore.dev> <70489.rc333683267@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/70489#discussion_r333880965
X-GitHub-Login: mmahut
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/misc/argbash/default.nix b/pkgs/development/tools/misc/argbash/default.nix
> @@ -0,0 +1,27 @@
> [...]
> +
> +  nativeBuildInputs = [ autoconf ];
> +
> +  makeFlags = [ "PREFIX=$(out)" ];
> +
> +  meta = with stdenv.lib; {
> +    description = "Bash argument parsing code generator";
> +    homepage = "https://argbash.io/";

Please keep the quote around the url, as per https://github.com/NixOS/rfcs/pull/45.
