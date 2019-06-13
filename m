From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] fbthrift: init at 2019.06.10.00
Date: Thu, 13 Jun 2019 19:38:59 +0000
Message-ID: <63097.rc293545475@nixpkgs.nixlore.dev>
In-Reply-To: <63097.patch.f622095d9d6b@nixpkgs.nixlore.dev>
References: <63097@nixpkgs.nixlore.dev> <63097.patch.f622095d9d6b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/63097#discussion_r293545475
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/fbthrift/default.nix b/pkgs/development/libraries/fbthrift/default.nix
> @@ -0,0 +1,46 @@
> [...]
> +    rev = "v${version}";
> +    sha256 = "1fx7awkmsqiy92nsxd78zfpkfvga8xwdhza87kml17v0zspf3b2w";
> +  };
> +
> +  nativeBuildInputs = [ cmake ];
> +
> +  buildInputs = [
> +    bison

Are all of these really linked against? Flex and bison are usually only used during build.
