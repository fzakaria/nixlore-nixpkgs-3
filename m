From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/15] dotnetCorePackages updates and add missing netcore versions
Date: Sat, 18 Jan 2020 17:14:33 +0000
Message-ID: <77961.rc368237637@nixpkgs.nixlore.dev>
In-Reply-To: <77961.patch.aabcc1b2c702@nixpkgs.nixlore.dev>
References: <77961@nixpkgs.nixlore.dev> <77961.patch.aabcc1b2c702@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/77961#discussion_r368237637
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/dotnet/default.nix b/pkgs/development/compilers/dotnet/default.nix
> @@ -11,30 +11,54 @@ let
> [...]
>  
>    sdk_2_1 = buildNetCoreSdk {
> -    version = "2.1.509";
> -    sha512 = "4B7DC25841F56AADDD685ADB227B362177268E3D052B4ADDDAC2530889B6506B7B4768B751AE75F131143424D02EEE77B4565DAD6B49048C39D2C47E39412FDF";
> +    version = "2.1.803";
> +    sha512 = "57d48d6ca1bd92ac348dc05220d984811c0cf005774d7afdfbbf125a842acb0a26572146ed25a7eb26f4e0404fe840b70d1e7ec1fb7c9a5c6cfe81fefc41b363";
> +  };
> +

  instead of just removing, please add deprection stub:
```
sdk_2_2 = throw "Dotnet SDK 2.2 is EOL, please use 3.1";
```
