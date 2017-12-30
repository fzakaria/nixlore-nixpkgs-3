From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] bitscope: init at 2017-12-28
Date: Sat, 30 Dec 2017 16:07:48 +0000
Message-ID: <33148.rc159124644@nixpkgs.nixlore.dev>
In-Reply-To: <33148.rc159124181@nixpkgs.nixlore.dev>
References: <33148@nixpkgs.nixlore.dev> <33148.rc159124181@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/33148#discussion_r159124644
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/electronics/bitscope/common.nix b/pkgs/applications/science/electronics/bitscope/common.nix
> @@ -0,0 +1,67 @@
> [...]
> +    inherit (attrs) version src;
> +
> +    name = "${toolName}-${version}";
> +
> +    meta = with stdenv.lib; {
> +      homepage = http://bitscope.com/software/;
> +      license = licenses.unfree;
> +      platforms = [ "i686-linux" "x86_64-linux" ];

so all the
```
else if stdenv.system == "i686-linux" then fetchurl
```
can be dropped as well then, right?
