From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python.pkgs.pytest-check: init at 0.3.5
Date: Tue, 17 Sep 2019 17:08:58 +0000
Message-ID: <68722.rc325284916@nixpkgs.nixlore.dev>
In-Reply-To: <68722.patch.97f2b7bfd7b0@nixpkgs.nixlore.dev>
References: <68722@nixpkgs.nixlore.dev> <68722.patch.97f2b7bfd7b0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/68722#discussion_r325284916
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pytest-check/default.nix b/pkgs/development/python-modules/pytest-check/default.nix
> @@ -0,0 +1,32 @@
> [...]
> +    rev = version;
> +    sha256 = "11wb4f4sp4cr5mzqdakrbycwgfr2p1sx1l91fa6525wnfvgc0qy3";
> +  };
> +
> +  checkInputs = [ pytest ];
> +
> +  propagatedBuildInputs = [
> +    pytest

We're preferring having `pytest` in `buildInputs` to make using multiple versions of pytest more convenient.
