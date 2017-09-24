From: "richardipsum" <richardipsum@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] luxio: init at 13
Date: Sun, 24 Sep 2017 15:05:06 +0000
Message-ID: <29742.rc140658773@nixpkgs.nixlore.dev>
In-Reply-To: <29742.rc140658315@nixpkgs.nixlore.dev>
References: <29742@nixpkgs.nixlore.dev> <29742.rc140658315@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/29742#discussion_r140658773
X-GitHub-Login: richardipsum
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/lua-packages.nix b/pkgs/top-level/lua-packages.nix
> @@ -270,6 +270,32 @@ let
> [...]
> +    nativeBuildInputs = [ which pkgconfig ];
> +    postPatch = ''
> +      patchShebangs .
> +    '';
> +    meta = {
> +      platforms = stdenv.lib.platforms.unix;
> +      license = stdenv.lib.licenses.mit;
> +      description = "Lightweight UNIX I/O and POSIX binding for Lua";

Done
