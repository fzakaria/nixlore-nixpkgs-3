From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dotnet-sdk: Add Darwin support to dotnetCorePackages
Date: Thu, 30 Jan 2020 00:51:36 +0000
Message-ID: <78787.rc372710609@nixpkgs.nixlore.dev>
In-Reply-To: <78787.patch.f5a480d07f9e@nixpkgs.nixlore.dev>
References: <78787@nixpkgs.nixlore.dev> <78787.patch.f5a480d07f9e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/78787#discussion_r372710609
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/dotnet/default.nix b/pkgs/development/compilers/dotnet/default.nix
> @@ -36,33 +43,46 @@ in rec {
> [...]
>  
>    sdk_3_1 = buildNetCoreSdk {
>      version = "3.1.101";
> -    sha512 = "eeee75323be762c329176d5856ec2ecfd16f06607965614df006730ed648a5b5d12ac7fd1942fe37cfc97e3013e796ef278e7c7bc4f32b8680585c4884a8a6a1";
> +    sha512 = if stdenv.isLinux
> +             then "eeee75323be762c329176d5856ec2ecfd16f06607965614df006730ed648a5b5d12ac7fd1942fe37cfc97e3013e796ef278e7c7bc4f32b8680585c4884a8a6a1"
> +             else "1bs0p7jm5gaarc4ss6zfakzw03g0hf8vshlvjpdnxj9mjhssk45gv6h2jlamfkhb0w1a0i1y7j86w9haamwq62d3crg7dskdk76a25j";
>    };

I think there's a more concise paradigm, but I forgot exactly how it's implemented, but it goes something like:
```
 sha512 = {
  "x86_64-darwin" = "1bs0p7jm5gaarc4ss6zfakzw03g0hf8vshlvjpdnxj9mjhssk45gv6h2jlamfkhb0w1a0i1y7j86w9haamwq62d3crg7dskdk76a25j";
  "x86_64-linux" = "eeee75323be762c329176d5856ec2ecfd16f06607965614df006730ed648a5b5d12ac7fd1942fe37cfc97e3013e796ef278e7c7bc4f32b8680585c4884a8a6a1";
}."${stdenv.system}"
```
makes more sense if we ever care to support ARM32/ARM64 which would just be:
```
 sha512 = {
  "x86_64-darwin" = "1bs0p7jm5gaarc4ss6zfakzw03g0hf8vshlvjpdnxj9mjhssk45gv6h2jlamfkhb0w1a0i1y7j86w9haamwq62d3crg7dskdk76a25j";
  "x86_64-linux" = "eeee75323be762c329176d5856ec2ecfd16f06607965614df006730ed648a5b5d12ac7fd1942fe37cfc97e3013e796ef278e7c7bc4f32b8680585c4884a8a6a1";
  "aarch64-linux" = "xxx";
}."${stdenv.system}"
```
