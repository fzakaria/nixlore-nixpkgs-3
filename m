From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] discord-rpc: init at 3.4.0
Date: Thu, 20 Jun 2019 03:04:10 +0000
Message-ID: <63496.rc295598604@nixpkgs.nixlore.dev>
In-Reply-To: <63496.patch.aab48064e9ae@nixpkgs.nixlore.dev>
References: <63496@nixpkgs.nixlore.dev> <63496.patch.aab48064e9ae@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/63496#discussion_r295598604
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/discord-rpc/default.nix b/pkgs/development/libraries/discord-rpc/default.nix
> @@ -0,0 +1,32 @@
> [...]
> +  };
> +
> +  nativeBuildInputs = [ cmake ];
> +  buildInputs = [ rapidjson ];
> +
> +  cmakeFlags = [
> +    "-DBUILD_SHARED_LIBS=true"
> +    "-DBUILD_EXAMPLES=${if buildExamples then "true" else "false"}"

`"-DBUILD_EXAMPLES=${lib.boolToString buildExamples"}` is another option.
