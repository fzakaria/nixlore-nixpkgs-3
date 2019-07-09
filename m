From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cpp-utilities: init at 4.17.1
Date: Tue, 09 Jul 2019 02:06:19 +0000
Message-ID: <64453.rc301369282@nixpkgs.nixlore.dev>
In-Reply-To: <64453.patch.780b84189df1@nixpkgs.nixlore.dev>
References: <64453@nixpkgs.nixlore.dev> <64453.patch.780b84189df1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/64453#discussion_r301369282
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/cpp-utilities/default.nix b/pkgs/development/libraries/cpp-utilities/default.nix
> @@ -0,0 +1,28 @@
> [...]
> +  nativeBuildInputs = [ cmake ];
> +  checkInputs = [ cppunit ];
> +  # Otherwise, tests fail since the resulting shared object libc++utilities.so is only available in PWD of the make files
> +  checkFlagsArray = [ "LD_LIBRARY_PATH=$(PWD)" ];
> +  doCheck = true;
> +
> +  meta = with stdenv.lib; {
> +    homepage = "https://github.com/Martchus/${pname}";

I wish you wouldn't use pname. it hurts readibility of metadata and makes it harder to copy/paste or use shortcuts from terminals
