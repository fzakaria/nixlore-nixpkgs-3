From: "thorstenweber83" <thorstenweber83@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libredwg: init at 0.10.1
Date: Mon, 06 Jul 2020 21:09:53 +0000
Message-ID: <71864.rc450481583@nixpkgs.nixlore.dev>
In-Reply-To: <71864.rc450471109@nixpkgs.nixlore.dev>
References: <71864@nixpkgs.nixlore.dev> <71864.rc450471109@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/71864#discussion_r450481583
X-GitHub-Login: thorstenweber83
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

I thought so, too and the 0.9. version of the PR did not need that.
But after rebasing it did not find libxml during check phase anymore.

Git bisect pointed to 6a97422a7555af7db66cd26cdafaff6aad5eb7c8 as the cause. Explicitly adding the dev output fixed it.
