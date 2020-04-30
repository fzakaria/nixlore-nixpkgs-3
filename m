From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] _3mux: 0.2.0 -> 1.0.1
Date: Thu, 30 Apr 2020 14:39:50 +0000
Message-ID: <86309.rc418061135@nixpkgs.nixlore.dev>
In-Reply-To: <86309.patch.f0a932979b08@nixpkgs.nixlore.dev>
References: <86309@nixpkgs.nixlore.dev> <86309.patch.f0a932979b08@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/86309#discussion_r418061135
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/3mux/default.nix b/pkgs/tools/misc/3mux/default.nix
> @@ -2,16 +2,20 @@
> [...]
> +    sha256 = "164jylifkdfsi3r6vmlp5afgly73fqfbad7lbr58wmy21l9x5rcj";
>    };
>  
> -  modSha256 = "1ag9lx8xcp2z9lrg404914zin45n8f4s08365yk71q5vyiwxjj3i";
> +  modSha256 = "1myhqqbh9dxlwc5lih5x20mg8y27p24y9xvdr0p4nbmz667a0dds";
> +
> +  postPatch = ''
> +    rm -rf fuzz

```
excludedPackages = [ "fuzz" ];
```
