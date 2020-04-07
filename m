From: "bqv" <bqv@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pythonPackages.psycopg2cffi: init at 2.8.1
Date: Tue, 07 Apr 2020 09:58:13 +0000
Message-ID: <84466.rc404686181@nixpkgs.nixlore.dev>
In-Reply-To: <84466.rc404679525@nixpkgs.nixlore.dev>
References: <84466@nixpkgs.nixlore.dev> <84466.rc404679525@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/84466#discussion_r404686181
X-GitHub-Login: bqv
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/psycopg2cffi/default.nix b/pkgs/development/python-modules/psycopg2cffi/default.nix
> @@ -0,0 +1,23 @@
> [...]
> +  version = "2.8.1";
> +
> +  src = fetchPypi {
> +    inherit pname version;
> +    sha256 = "0yc0cxxkfr35kd959wsagxfhy6ikbix71rp9x0rmn858fxa4vapw";
> +  };
> +
> +  buildInputs = [ six ] ++ lib.optional stdenv.isDarwin openssl;

I'm not entirely sure, since for my use case this doesn't currently work. What would I have to change if it were?
