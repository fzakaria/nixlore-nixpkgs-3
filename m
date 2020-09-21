From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ibus-rime: Init at 1.4.0
Date: Mon, 21 Sep 2020 07:00:04 +0000
Message-ID: <77877.rc491826577@nixpkgs.nixlore.dev>
In-Reply-To: <77877.patch.9eb7233fae30@nixpkgs.nixlore.dev>
References: <77877@nixpkgs.nixlore.dev> <77877.patch.9eb7233fae30@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/77877#discussion_r491826577
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/inputmethods/ibus-engines/ibus-rime/default.nix b/pkgs/tools/inputmethods/ibus-engines/ibus-rime/default.nix
> @@ -0,0 +1,80 @@
> [...]
> +    repo = "ibus-rime";
> +    rev = version;
> +    sha256 = "0zbajz7i18vrqwdyclzywvsjg6qzaih64jhi3pkxp7mbw8jc5vhy";
> +  };
> +
> +  nativeBuildInputs = [
> +    cmake
> +    pkgconfig

In new expressions, `pkg-config` should be used instead of the `pkgconfig` alias.
