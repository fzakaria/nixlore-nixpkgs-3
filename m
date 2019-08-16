From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] starship: init at 0.10.1
Date: Fri, 16 Aug 2019 21:55:01 +0000
Message-ID: <66730.rc314902823@nixpkgs.nixlore.dev>
In-Reply-To: <66730.patch.d90a2245d2bf@nixpkgs.nixlore.dev>
References: <66730@nixpkgs.nixlore.dev> <66730.patch.d90a2245d2bf@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/66730#discussion_r314902823
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/starship/default.nix b/pkgs/tools/misc/starship/default.nix
> @@ -0,0 +1,24 @@
> [...]
> +  src = fetchFromGitHub {
> +    owner = "starship";
> +    repo = "starship";
> +    rev = "v${version}";
> +    sha256 = "045lq4nsrdssmqbcj0551f2c5qd2rcvhs8gr4p4iniv7s89yz1xl";
> +  };
> +
> +  buildInputs = with pkgs; [ openssl pkgconfig ];

```suggestion
  buildInputs = [ openssl pkgconfig ];
```
