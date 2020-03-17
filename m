From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pyexiv2: 0.3.2 -> 2.1.0
Date: Tue, 17 Mar 2020 23:51:39 +0000
Message-ID: <82771.rc394035221@nixpkgs.nixlore.dev>
In-Reply-To: <82771.patch.2e660b086636@nixpkgs.nixlore.dev>
References: <82771@nixpkgs.nixlore.dev> <82771.patch.2e660b086636@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/82771#discussion_r394035221
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pyexiv2/default.nix b/pkgs/development/python-modules/pyexiv2/default.nix
> @@ -1,28 +1,46 @@
> [...]
> +    # XXX: pyexiv2 needs libexiv2 in its own library directory.
> +    ln -sf "${exiv2.out}/lib/libexiv2.so" "./pyexiv2/lib/libexiv2.so"
> +  '';
>  
> -  meta = {
> +  meta = with stdenv.lib; {
> +    description = "Python bindings for exiv2, for reading/writing EXIF data.";
> +    homepage = https://github.com/LeoHsiao1/pyexiv2/;

rfc 45
```suggestion
    homepage = "https://github.com/LeoHsiao1/pyexiv2";
```
