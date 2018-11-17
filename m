From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] Add openconnect pa
Date: Sat, 17 Nov 2018 19:25:02 +0000
Message-ID: <50513.rc234418456@nixpkgs.nixlore.dev>
In-Reply-To: <50513.patch.88eb07017fde@nixpkgs.nixlore.dev>
References: <50513@nixpkgs.nixlore.dev> <50513.patch.88eb07017fde@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50513#discussion_r234418456
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/openconnect_pa/default.nix b/pkgs/tools/networking/openconnect_pa/default.nix
> @@ -0,0 +1,46 @@
> [...]
> +
> +  nativeBuildInputs = [ pkgconfig autoreconfHook ];
> +  propagatedBuildInputs = [ vpnc openssl gnutls gmp libxml2 stoken zlib ];
> +  
> +  meta = {
> +    description = "OpenConnect client extended to support Palo Alto Networks' GlobalProtect VPN";
> +    homepage = https://github.com/dlenski/openconnect/;
> +    license = stdenv.lib.licenses.lgpl21;

```suggestion
    license = licenses.lgpl21;
```
And likewise with the rest.
