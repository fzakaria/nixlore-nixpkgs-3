From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] fprintd, libfprint : update to 1.90.1
Date: Tue, 19 May 2020 11:55:48 +0000
Message-ID: <75435.rc427243644@nixpkgs.nixlore.dev>
In-Reply-To: <75435.patch.8c9dc6df6107@nixpkgs.nixlore.dev>
References: <75435@nixpkgs.nixlore.dev> <75435.patch.8c9dc6df6107@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/75435#discussion_r427243644
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/libpam-wrapper/default.nix b/pkgs/development/libraries/libpam-wrapper/default.nix
> @@ -0,0 +1,32 @@
> [...]
> +    url = "git://git.samba.org/pam_wrapper.git";
> +    rev = "pam_wrapper-${version}";
> +    sha256 = "00mqhsashx7njrvxz085d0b88nizhdy7m3x17ip5yhvwsl63km6p";
> +  };
> +
> +  nativeBuildInputs = [ cmake ] ++ stdenv.lib.optional enablePython [ python ];
> +
> +  buildInputs = [ linux-pam ];

Maybe add a comment that we need to use linux-pam otherwise it breaks fprintd.
