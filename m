From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gocryptfs: 1.6.1 -> 1.7
Date: Thu, 11 Jul 2019 13:38:32 +0000
Message-ID: <64614.rc302547264@nixpkgs.nixlore.dev>
In-Reply-To: <64614.patch.dccd1e9d052b@nixpkgs.nixlore.dev>
References: <64614@nixpkgs.nixlore.dev> <64614.patch.dccd1e9d052b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/64614#discussion_r302547264
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/filesystems/gocryptfs/default.nix b/pkgs/tools/filesystems/gocryptfs/default.nix
> @@ -18,10 +20,18 @@ buildGoPackage rec {
> [...]
>      repo = "gocryptfs";
> -    rev = version;
> -    sha256 = "0aqbl25g48b4jp6l09k6kic6w3p0q7d9ip2wvrcvh8lhnrbdkhzd";
> +    rev = "v${version}";
> +    sha256 = "1sr3i73haw07faqpw785cdda2kna8q3a0zhwab1p3i935rvp4qaa";
>    };
>  
> +  patches = [

```suggestion
  # Fixes build on darwin, drop in next release
  patches = [
```
