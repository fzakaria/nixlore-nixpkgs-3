From: "lassulus" <lassulus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] the-way: init at 0.3.2
Date: Thu, 18 Jun 2020 16:46:46 +0000
Message-ID: <87710.rc442364815@nixpkgs.nixlore.dev>
In-Reply-To: <87710.patch.08d391fc41a5@nixpkgs.nixlore.dev>
References: <87710@nixpkgs.nixlore.dev> <87710.patch.08d391fc41a5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/87710#discussion_r442364815
X-GitHub-Login: lassulus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/the-way/default.nix b/pkgs/development/tools/the-way/default.nix
> @@ -0,0 +1,24 @@
> [...]
> +  src = fetchFromGitHub {
> +    owner = "out-of-cheese-error";
> +    repo = pname;
> +    rev = "v${version}";
> +    sha256 = "02aa4iwwi89r6sj1q5sj74n2cy1rj94yfh39cp97zlx4lam9pj6b";
> +  };
> +
> +  cargoSha256 = "1360ls1i5v0x4ksmrzhvh5mvpl1fx8zr8w3sp9rs8hqkrxa78qfa";

seems the hash doesn't match: 
```
hash mismatch in fixed-output derivation '/nix/store/47mviv4z6s6dmwm2ph714sb9ghbbn1x6-the-way-0.3.2-vendor.tar.gz':
  wanted: sha256:1360ls1i5v0x4ksmrzhvh5mvpl1fx8zr8w3sp9rs8hqkrxa78qfa
  got:    sha256:09d9gaa83djfkfdx3m4d3kkq550q8y67wb292mrj4xb0kcfrhnpq
```
