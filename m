From: "azahi" <azahi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] yubikey-agent: 0.1.6 -> 0.2.0
Date: Mon, 21 Dec 2026 10:01:39 +0000
Message-ID: <605248.rc4999538012@nixpkgs.nixlore.dev>
In-Reply-To: <605248.patch.2c02823e38e3@nixpkgs.nixlore.dev>
References: <605248@nixpkgs.nixlore.dev> <605248.patch.2c02823e38e3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605248#discussion_r4999538012
X-GitHub-Login: azahi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261221100139.wV0SkF37jXNDFXnaKdCfwAHkFHpZgTHny3ZAWH86dBs@z>

> diff --git a/pkgs/by-name/yu/yubikey-agent/package.nix b/pkgs/by-name/yu/yubikey-agent/package.nix
> @@ -11,25 +11,23 @@
> [...]
>    '';
>  
> -  vendorHash = "sha256-+IRPs3wm3EvIgfQRpzcVpo2JBaFQlyY/RI1G7XfVS84=";
> -
> -  doCheck = false;
> +  vendorHash = "sha256-yPzy0r5ogxSE6A433OalqcGVuEvtLm+Vn2fRSXfWdk4=";
>  
>    subPackages = [ "." ];

```suggestion
  ldflags = [ "-s" ];
```

https://go.dev/doc/go1.22#linker
#601119

Also, there's no `main.Version` to set (I didn't find one).
