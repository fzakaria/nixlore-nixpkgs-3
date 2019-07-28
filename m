From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sequoia: init at 0.9.0
Date: Sun, 28 Jul 2019 07:45:29 +0000
Message-ID: <65475.rc307989775@nixpkgs.nixlore.dev>
In-Reply-To: <65475.patch.b9b75d971f6d@nixpkgs.nixlore.dev>
References: <65475@nixpkgs.nixlore.dev> <65475.patch.b9b75d971f6d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/65475#discussion_r307989775
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/security/sequoia/default.nix b/pkgs/tools/security/sequoia/default.nix
> @@ -0,0 +1,74 @@
> [...]
> +    owner = "sequoia-pgp";
> +    repo = pname;
> +    rev = "v${version}";
> +    sha256 = "13dzwdzz33dy2lgnznsv8wqnw2501f2ggrkfwpqy5x6d1kgms8rj";
> +  };
> +  cargoSha256 = "1zcnkpzcar3a2fk2rn3i3nb70b59ds9fpfa44f15r3aaxajsdhdi";
> +
> +  pyenv = if pythonSupport then

When generating bindings we should not use `python.withPackages` because the packages may be needed during run-time. Add the run-time deps to `propagatedBuildInputs` when `pythonSupport`
