From: "lukateras" <lukateras@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] acme-client: init at 0.1.6
Date: Thu, 18 Jan 2018 07:18:26 +0000
Message-ID: <33996.rc162264390@nixpkgs.nixlore.dev>
In-Reply-To: <33996.patch.179452154b4d@nixpkgs.nixlore.dev>
References: <33996@nixpkgs.nixlore.dev> <33996.patch.179452154b4d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/33996#discussion_r162264390
X-GitHub-Login: lukateras
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/acme-client/default.nix b/pkgs/tools/networking/acme-client/default.nix
> @@ -0,0 +1,36 @@
> [...]
> +  preConfigure = ''
> +    export PREFIX="$out"
> +  '';
> +
> +  meta = {
> +    homepage = https://kristaps.bsd.lv/acme-client/;
> +    description = "Secure acme/Let's Encrypt client";
> +    platforms = stdenv.lib.platforms.all;

If `meta` had `with stdenv.lib`, it could have been omitted on individual attributes:

```
meta = with stdenv.lib; {
  platforms = platforms.all;
  license = licenses.isc;
}
```

Also, it seems unlikely to me that it would run on Windows: probably you've meant `platforms.unix`.
