From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] Add some Guile packages
Date: Tue, 29 Dec 2020 04:40:02 +0000
Message-ID: <79650.rc549565404@nixpkgs.nixlore.dev>
In-Reply-To: <79650.patch.064bb8a4bfae@nixpkgs.nixlore.dev>
References: <79650@nixpkgs.nixlore.dev> <79650.patch.064bb8a4bfae@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/79650#discussion_r549565404
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/guile-modules/guile-ssh/default.nix b/pkgs/development/guile-modules/guile-ssh/default.nix
> @@ -0,0 +1,23 @@
> [...]
> +  src = fetchFromGitHub {
> +    owner = "artyom-poptsov";
> +    repo = pname;
> +    rev = "v${version}";
> +    sha256 = "054hd9rzfhb48gc1hw3rphhp0cnnd4bs5qmidy5ygsyvy9ravlad";
> +  };
> +
> +  nativeBuildInputs = [ autoreconfHook pkgconfig which texinfo ];  # Which is probably a hack

```suggestion
  nativeBuildInputs = [ autoreconfHook pkg-config which texinfo ];
```
