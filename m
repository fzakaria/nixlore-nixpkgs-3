From: "markuskowa" <markuskowa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libfabric: init at 1.10.0
Date: Tue, 28 Apr 2020 15:01:06 +0000
Message-ID: <86218.rc416686046@nixpkgs.nixlore.dev>
In-Reply-To: <86218.patch.75a3a9af8d73@nixpkgs.nixlore.dev>
References: <86218@nixpkgs.nixlore.dev> <86218.patch.75a3a9af8d73@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/86218#discussion_r416686046
X-GitHub-Login: markuskowa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/libfabric/default.nix b/pkgs/os-specific/linux/libfabric/default.nix
> @@ -0,0 +1,31 @@
> [...]
> +  '';
> +
> +  configureFlags = [ "--enable-psm2=${libpsm2}" ] ;
> +
> +  meta = with stdenv.lib; {
> +    homepage = "http://libfabric.org/";
> +    description = "Open Fabric Interfaces";
> +    license = with licenses; [ gpl2 bsd3 ];

```suggestion
    license = with licenses; [ gpl2 bsd2 ];
```
