From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libredwg: init at 0.10.1
Date: Mon, 06 Jul 2020 21:38:09 +0000
Message-ID: <71864.rc450493486@nixpkgs.nixlore.dev>
In-Reply-To: <71864.rc450471109@nixpkgs.nixlore.dev>
References: <71864@nixpkgs.nixlore.dev> <71864.rc450471109@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/71864#discussion_r450493486
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/libredwg/default.nix b/pkgs/development/libraries/libredwg/default.nix
> @@ -0,0 +1,42 @@
> [...]
> +    rev = version;
> +    sha256 = "sha256:1zd721z2nriw1jlrh4y1fj59b0dnymhd4kwp8rqw16bs84gda37n";
> +  };
> +
> +  nativeBuildInputs = [ autoreconfHook pkgconfig texinfo ];
> +
> +  buildInputs = [ pcre2 ]
> +    ++ lib.optionals enablePython [ python swig libxml2 libxml2.dev ]

Oh, right, you are replacing `libxml2` with a Python package. Is that needed? I would not expect swig generated bindings to interface with python libxml2 module. Maybe add a comment with an explanation since it is unexpected.
