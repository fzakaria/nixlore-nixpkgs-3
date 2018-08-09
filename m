From: "angerman" <angerman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] Support building putty for windows
Date: Thu, 09 Aug 2018 00:12:57 +0000
Message-ID: <44632.rc208773664@nixpkgs.nixlore.dev>
In-Reply-To: <44632.patch.e575275de74f@nixpkgs.nixlore.dev>
References: <44632@nixpkgs.nixlore.dev> <44632.patch.e575275de74f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44632#discussion_r208773664
X-GitHub-Login: angerman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/windows/mingw-w64/common.nix b/pkgs/os-specific/windows/mingw-w64/common.nix
> @@ -1,16 +1,11 @@
> [...]
> -    sha256 = "1d4wrjfdlq5xqpv9zg6ssw4lm8jnv6522xf7d6zbjygmkswisq1a";
> +    sha256 = "00zq3z1hbzd5yzmskskjg79xrzwsqx7ihyprfaxy4hb897vf29sm";
>    };
> -
> -  configureFlags = [
> -    "--enable-idl"
> -    "--enable-secure-api"
> -  ];

I’m pretty sure we want to al least retain the secure-api. Otherwise this will result in frequent missing symbol issues.
