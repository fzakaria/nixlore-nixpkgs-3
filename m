From: "lukateras" <lukateras@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] fastpbkdf2: init at version 1.0.0
Date: Fri, 29 Dec 2017 03:40:29 +0000
Message-ID: <33155.rc159022570@nixpkgs.nixlore.dev>
In-Reply-To: <33155.patch.2ec2408bef89@nixpkgs.nixlore.dev>
References: <33155@nixpkgs.nixlore.dev> <33155.patch.2ec2408bef89@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/33155#discussion_r159022570
X-GitHub-Login: lukateras
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/fastpbkdf2/default.nix b/pkgs/development/libraries/fastpbkdf2/default.nix
> @@ -0,0 +1,28 @@
> [...]
> +    cp *.a $out/lib
> +    cp fastpbkdf2.h $out/include/fastpbkdf2
> +  '';
> +
> +  meta = with stdenv.lib; {
> +    description = "A fast PBKDF2-HMAC-{SHA1,SHA256,SHA512} implementation in C";
> +    homepage = https://github.com/ctz/fastpbkdf2;
> +    licenses = licenses.cc0;

Doesn't evaluate. It should be `license = licenses.cc0;`
