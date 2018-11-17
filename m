From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] Add openconnect pa
Date: Sat, 17 Nov 2018 19:44:02 +0000
Message-ID: <50513.rc234418983@nixpkgs.nixlore.dev>
In-Reply-To: <50513.patch.88eb07017fde@nixpkgs.nixlore.dev>
References: <50513@nixpkgs.nixlore.dev> <50513.patch.88eb07017fde@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50513#discussion_r234418983
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/openconnect_pa/default.nix b/pkgs/tools/networking/openconnect_pa/default.nix
> @@ -0,0 +1,42 @@
> [...]
> +  propagatedBuildInputs = [ vpnc openssl gnutls gmp libxml2 stoken zlib ];
> +  
> +  meta = with stdenv.lib; {
> +    description = "OpenConnect client extended to support Palo Alto Networks' GlobalProtect VPN";
> +    homepage = https://github.com/dlenski/openconnect/;
> +    license = licenses.lgpl21;
> +    maintainers = with stdenv.lib.maintainers; [ chessai ];
> +    platforms = stdenv.lib.platforms.linux;

```suggestion
    platforms = platforms.linux;
```
