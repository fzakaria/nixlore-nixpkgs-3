From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] arrow-cpp: init at 0.8.0
Date: Sun, 18 Mar 2018 10:29:45 +0000
Message-ID: <37196.rc175284082@nixpkgs.nixlore.dev>
In-Reply-To: <37196.patch.cdf612bc0d86@nixpkgs.nixlore.dev>
References: <37196@nixpkgs.nixlore.dev> <37196.patch.cdf612bc0d86@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37196#discussion_r175284082
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/arrow-cpp/default.nix b/pkgs/development/libraries/arrow-cpp/default.nix
> @@ -0,0 +1,39 @@
> [...]
> +  ZLIB_HOME = symlinkJoin { name="zlib-wrap"; paths = [ zlib.dev zlib.static ]; };
> +  ZSTD_HOME = zstd;
> +
> +  meta = {
> +    description = "A  cross-language development platform for in-memory data";
> +    homepage = https://arrow.apache.org/;
> +    license = stdenv.lib.licenses.asl20;
> +    platforms = stdenv.lib.platforms.unix;

Are you going to maintain this expression?
