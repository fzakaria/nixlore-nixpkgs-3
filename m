From: "bhipple" <bhipple@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cargo edit: 0.5.0 -> 0.6.0
Date: Sat, 21 Mar 2020 14:30:19 +0000
Message-ID: <83070.rc395997310@nixpkgs.nixlore.dev>
In-Reply-To: <83070.patch.84ac1d59a8b8@nixpkgs.nixlore.dev>
References: <83070@nixpkgs.nixlore.dev> <83070.patch.84ac1d59a8b8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/83070#discussion_r395997310
X-GitHub-Login: bhipple
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/package-management/cargo-edit/default.nix b/pkgs/tools/package-management/cargo-edit/default.nix
> @@ -4,25 +4,27 @@
> [...]
>  
> -  cargoSha256 = "1zwkar914zyghky09lgk0s374m5d6yccn0m15bqlgxxyymg4b59y";
> +  cargoSha256 = "0b06jsilj87rnr1qlarn29hnz0i9p455fdxg6nf6r2fli2xpv1f0";
>  
>    nativeBuildInputs = [ pkg-config ];
>    buildInputs = [ openssl ] ++ lib.optionals stdenv.isDarwin [ libiconv darwin.apple_sdk.frameworks.Security ];
>  
> +  checkPhase = null; # integration tests depend on changing cargo config

```suggestion
  doCheck = false; # integration tests depend on changing cargo config
```
Accomplishes the same thing, but idiomatically we use `doCheck = false`.
