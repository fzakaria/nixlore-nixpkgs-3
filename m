From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] date: init at v2.4.1
Date: Sun, 02 Feb 2020 21:54:38 +0000
Message-ID: <78458.rc373878382@nixpkgs.nixlore.dev>
In-Reply-To: <78458.patch.1aec384e7e8c@nixpkgs.nixlore.dev>
References: <78458@nixpkgs.nixlore.dev> <78458.patch.1aec384e7e8c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/78458#discussion_r373878382
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/date/default.nix b/pkgs/development/libraries/date/default.nix
> @@ -0,0 +1,38 @@
> [...]
> +  nativeBuildInputs = [ cmake ninja ];
> +
> +  buildInputs = [ curl ];
> +
> +  cmakeFlags = [
> +    "-DBUILD_TZ_LIB=true"
> +    "-DBUILD_SHARED_LIBS=true"
> +  ];

It would be nice to enable `USE_SYSTEM_TZ_DB`.
