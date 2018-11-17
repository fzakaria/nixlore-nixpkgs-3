From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] Add openconnect pa
Date: Sat, 17 Nov 2018 19:24:22 +0000
Message-ID: <50513.rc234418440@nixpkgs.nixlore.dev>
In-Reply-To: <50513.patch.88eb07017fde@nixpkgs.nixlore.dev>
References: <50513@nixpkgs.nixlore.dev> <50513.patch.88eb07017fde@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50513#discussion_r234418440
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/openconnect_pa/default.nix b/pkgs/tools/networking/openconnect_pa/default.nix
> @@ -0,0 +1,46 @@
> [...]
> +  postInstall = ''
> +    # ldconfig
> +  '';
> +
> +  nativeBuildInputs = [ pkgconfig autoreconfHook ];
> +  propagatedBuildInputs = [ vpnc openssl gnutls gmp libxml2 stoken zlib ];
> +  
> +  meta = {

```suggestion
  meta = with stdenv.lib; {
```
