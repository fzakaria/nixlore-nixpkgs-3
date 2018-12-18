From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Gif for cli
Date: Tue, 18 Dec 2018 13:13:33 +0000
Message-ID: <52201.rc242530674@nixpkgs.nixlore.dev>
In-Reply-To: <52201.patch.cf97a0372f50@nixpkgs.nixlore.dev>
References: <52201@nixpkgs.nixlore.dev> <52201.patch.cf97a0372f50@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/52201#discussion_r242530674
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/x256/default.nix b/pkgs/development/python-modules/x256/default.nix
> @@ -0,0 +1,21 @@
> [...]
> +  };
> +
> +  meta = with stdenv.lib; {
> +    description = "Find the nearest xterm 256 color index for an RGB";
> +    homepage = https://github.com/magarcia/python-x256;
> +    license = licenses.mit;
> +    maintainers = with maintainers; [ Scriptkiddi ];
> +    platforms = platforms.unix;

Unless there is a reason to, `platforms` should not be set for `buildPython*`. It will be set automatically.
