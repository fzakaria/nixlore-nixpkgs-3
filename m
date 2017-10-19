From: "peterhoeg" <peterhoeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] theft: init at 0.4.3
Date: Thu, 19 Oct 2017 08:28:07 +0000
Message-ID: <30568.rc145630385@nixpkgs.nixlore.dev>
In-Reply-To: <30568.patch.5e21db46dfe5@nixpkgs.nixlore.dev>
References: <30568@nixpkgs.nixlore.dev> <30568.patch.5e21db46dfe5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/30568#discussion_r145630385
X-GitHub-Login: peterhoeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/theft/default.nix b/pkgs/development/libraries/theft/default.nix
> @@ -0,0 +1,33 @@
> [...]
> +  preConfigure = "patchShebangs ./scripts/mk_bits_lut";
> +  # doCheck = true;
> +  
> +  propagatedBuildInputs = [ ];
> +
> +  buildInputs = [ ];
> +
> +  installFlags = [ "PREFIX=$(out)" ];

This should be passed to the configure phase automatically. Are you sure this is needed?
