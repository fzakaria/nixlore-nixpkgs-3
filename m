From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] fava: init at 1.0
Date: Sat, 01 Oct 2016 13:18:19 +0000
Message-ID: <15785.rc81450039@nixpkgs.nixlore.dev>
In-Reply-To: <15785.patch.fb1114d55150@nixpkgs.nixlore.dev>
References: <15785@nixpkgs.nixlore.dev> <15785.patch.fb1114d55150@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/15785#discussion_r81450039
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/office/fava/default.nix b/pkgs/applications/office/fava/default.nix
> @@ -0,0 +1,73 @@
> [...]
> +    src = pkgs.fetchurl {
> +      url = "mirror://pypi/b/beancount/${name}.tar.gz";
> +      sha256 = "0x7mflb6s1s0jd3pbcyf9rk19fj78spwpyb8ha7nslklfizml7qh";
> +    };
> +
> +    buildInputs = with python3Packages; [ nose ];
> +
> +    # Automatic tests cannot be run because it needs to import some local modules for tests.

what modules? Its quite common that we have some test dependencies.
