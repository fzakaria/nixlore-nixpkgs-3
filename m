From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] vcftools: init at 0.1.15
Date: Tue, 07 Nov 2017 10:50:06 +0000
Message-ID: <31339.rc149331294@nixpkgs.nixlore.dev>
In-Reply-To: <31339.patch.768c71932bdd@nixpkgs.nixlore.dev>
References: <31339@nixpkgs.nixlore.dev> <31339.patch.768c71932bdd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/31339#discussion_r149331294
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/biology/vcftools/default.nix b/pkgs/applications/science/biology/vcftools/default.nix
> @@ -0,0 +1,24 @@
> [...]
> +  src = fetchFromGitHub {
> +    repo = pname;
> +    owner = "vcftools";
> +    rev = "v${version}";
> +    sha256 = "15yxr4kidqb42gkbd6rjra6b07wpl6rgivlh9q73yavh5myafqk4";
> +  };
> +
> +  buildInputs = [ autoreconfHook pkgconfig zlib perl ];

```diff
- buildInputs = [ autoreconfHook pkgconfig zlib perl ];
+ buildInputs = [ zlib perl ];
+ nativeBuildInputs = [ autoreconfHook pkgconfig ];
```
