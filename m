From: "xeji" <xeji@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] form: init at 4.2.0
Date: Tue, 22 May 2018 17:25:06 +0000
Message-ID: <40693.rc189986265@nixpkgs.nixlore.dev>
In-Reply-To: <40693.patch.5b71c8637094@nixpkgs.nixlore.dev>
References: <40693@nixpkgs.nixlore.dev> <40693.patch.5b71c8637094@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40693#discussion_r189986265
X-GitHub-Login: xeji
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/math/form/default.nix b/pkgs/applications/science/math/form/default.nix
> @@ -0,0 +1,22 @@
> [...]
> +  buildInputs = [ gmp zlib ];
> +
> +  meta = with stdenv.lib; {
> +    description = "The FORM project for symbolic manipulation of very big expressions";
> +    homepage = https://www.nikhef.nl/~form/;
> +    license = licenses.gpl3;
> +    maintainers = [ maintainers.veprbl ];
> +    platforms = lib.platforms.unix;

doesn't build because of the `lib` left over here.
