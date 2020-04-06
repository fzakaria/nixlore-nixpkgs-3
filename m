From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pythonPackages.psycopg2cffi: init at 2.8.1
Date: Mon, 06 Apr 2020 19:09:19 +0000
Message-ID: <84466.rc404324471@nixpkgs.nixlore.dev>
In-Reply-To: <84466.patch.a95aaa617429@nixpkgs.nixlore.dev>
References: <84466@nixpkgs.nixlore.dev> <84466.patch.a95aaa617429@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/84466#discussion_r404324471
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/psycopg2cffi/default.nix b/pkgs/development/python-modules/psycopg2cffi/default.nix
> @@ -0,0 +1,21 @@
> [...]
> +  src = fetchPypi {
> +    inherit pname version;
> +    sha256 = "0yc0cxxkfr35kd959wsagxfhy6ikbix71rp9x0rmn858fxa4vapw";
> +  };
> +
> +  buildInputs = lib.optional stdenv.isDarwin openssl;
> +  nativeBuildInputs = [ postgresql ];
> +

```suggestion
  nativeBuildInputs = [ cffi postgresql ];
  propagatedBuildInputs = [ six ];

```
