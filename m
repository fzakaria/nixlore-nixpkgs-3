From: "LnL7" <LnL7@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] makerpm: init at 1.0
Date: Sat, 31 Dec 2016 12:32:33 +0000
Message-ID: <21529.rc94273059@nixpkgs.nixlore.dev>
In-Reply-To: <21529.patch.4073aaa7e19d@nixpkgs.nixlore.dev>
References: <21529@nixpkgs.nixlore.dev> <21529.patch.4073aaa7e19d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/21529#discussion_r94273059
X-GitHub-Login: LnL7
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/makerpm/default.nix b/pkgs/development/tools/makerpm/default.nix
> @@ -0,0 +1,25 @@
> [...]
> +  };
> +
> +  meta = {
> +    homepage = https://github.com/ivan-tkatchev/makerpm/;
> +    description = "A clean, simple RPM packager reimplemented completely from scratch";
> +    license = stdenv.lib.licenses.free;
> +    platforms = stdenv.lib.platforms.all;
> +    maintainers = [ "tkatchev@gmail.com" ];

You should add an attribute to [lib/maintainers.nix](https://github.com/NixOS/nixpkgs/blob/master/lib/maintainers.nix) and use `stdenv.lib.maintainers`.
The convention is to use your github username a the attribute name.
