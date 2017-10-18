From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] [RDY] init gpg python bindings + Alot: 0.5.1 -> 0.7.0
Date: Wed, 18 Oct 2017 10:31:23 +0000
Message-ID: <30429.rc145374984@nixpkgs.nixlore.dev>
In-Reply-To: <30429.rc145374583@nixpkgs.nixlore.dev>
References: <30429@nixpkgs.nixlore.dev> <30429.rc145374583@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/30429#discussion_r145374984
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/gpg/default.nix b/pkgs/development/python-modules/gpg/default.nix
> @@ -0,0 +1,40 @@
> [...]
> +    swig2
> +  ];
> +
> +  meta = with stdenv.lib; {
> +    homepage = https://www.gnupg.org;
> +    description = "GPG bindings for python";
> +    license = licenses.lgpl2;
> +    platforms = platforms.linux;

right, then `gpgme` is broken on darwin for unrelated reasons and we can ignore this build on travis.
