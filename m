From: "prusnak" <prusnak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] pam_gnupg: init at fbd75b7
Date: Thu, 09 Jan 2020 14:37:55 +0000
Message-ID: <77002.rc364772181@nixpkgs.nixlore.dev>
In-Reply-To: <77002.patch.796a6d6cf0a6@nixpkgs.nixlore.dev>
References: <77002@nixpkgs.nixlore.dev> <77002.patch.796a6d6cf0a6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/77002#discussion_r364772181
X-GitHub-Login: prusnak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/pam_gnupg/default.nix b/pkgs/os-specific/linux/pam_gnupg/default.nix
> @@ -0,0 +1,30 @@
> [...]
> +
> +  preAutoreconf = ''
> +    mkdir m4
> +  '';
> +
> +  configurePhase = ''
> +    ./configure --prefix=$out --with-moduledir=$out/lib/security
> +  '';

replace with:

```
configureFlags = [ "--with-moduledir=$out/lib/security" ];
```
