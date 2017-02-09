From: "joachifm" <joachifm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Cdo: init at 1.7.2
Date: Thu, 09 Feb 2017 14:57:20 +0000
Message-ID: <22496.rc100323504@nixpkgs.nixlore.dev>
In-Reply-To: <22496.patch.cc916873af4a@nixpkgs.nixlore.dev>
References: <22496@nixpkgs.nixlore.dev> <22496.patch.cc916873af4a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/22496#discussion_r100323504
X-GitHub-Login: joachifm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/cdo/default.nix b/pkgs/development/libraries/cdo/default.nix
> @@ -0,0 +1,60 @@
> [...]
> +  src = fetchurl {
> +    url = "https://code.zmaw.de/attachments/download/12760/${name}.tar.gz";
> +    sha256 = "4c43eba7a95f77457bfe0d30fb82382b3b5f2b0cf90aca6f0f0a008f6cc7e697";
> +  };
> +
> +  # Configure phase
> +  configureFlags = ''
> +    ${if enable_data then       "--enable-data" else ""}

Please consider using `optionalString` or specifying `configureFlags` as a list of strings, using `optional(s)` for optional flags.
