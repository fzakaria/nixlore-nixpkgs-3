From: "c0bw3b" <c0bw3b@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] seasocks: init at 1.4.2
Date: Mon, 22 Apr 2019 15:52:18 +0000
Message-ID: <59965.rc277333792@nixpkgs.nixlore.dev>
In-Reply-To: <59965.patch.d41814dd00b0@nixpkgs.nixlore.dev>
References: <59965@nixpkgs.nixlore.dev> <59965.patch.d41814dd00b0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/59965#discussion_r277333792
X-GitHub-Login: c0bw3b
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/seasocks/default.nix b/pkgs/development/libraries/seasocks/default.nix
> @@ -0,0 +1,23 @@
> [...]
> +  src = fetchFromGitHub {
> +    owner = "mattgodbolt";
> +    repo = "seasocks";
> +    rev = "v${version}";
> +    sha256 = "1vzdhp61bq2bddz7kkpygdq5adxdspjw1q6a03j6qyyimapblrg8";
> +  };
> +
> +  buildInputs = [ cmake zlib python ];

```suggestion
  nativeBuildInputs = [ cmake ];
  buildInputs = [ zlib python ];
```
The reason is that CMake is needed only at build-time but not at run-time
