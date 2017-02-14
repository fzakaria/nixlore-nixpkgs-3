From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] freeipa: init at 4.4.3
Date: Tue, 14 Feb 2017 16:48:34 +0000
Message-ID: <22789.rc101083307@nixpkgs.nixlore.dev>
In-Reply-To: <22789.patch.d013f7f5b777@nixpkgs.nixlore.dev>
References: <22789@nixpkgs.nixlore.dev> <22789.patch.d013f7f5b777@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/22789#discussion_r101083307
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
> @@ -32131,6 +32131,128 @@ EOF
> [...]
> +    '';
> +
> +    meta = {
> +      description = "Python binding for NSS";
> +      homepage    = https://developer.mozilla.org/en-US/docs/Mozilla/Projects/NSS/Python_binding_for_NSS;
> +      license     = licenses.mpl20;
> +      maintainers = with maintainers; [ e-user ];
> +      platforms   = platforms.all;

Python packages inherit `meta.platforms` from the interpreter, so no need to pass it here.
