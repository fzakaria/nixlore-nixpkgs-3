From: "c0bw3b" <c0bw3b@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rambox: 0.6.1 -> 0.6.2
Date: Thu, 15 Nov 2018 16:18:21 +0000
Message-ID: <50408.rc233910682@nixpkgs.nixlore.dev>
In-Reply-To: <50408.patch.fb7abdaea1a0@nixpkgs.nixlore.dev>
References: <50408@nixpkgs.nixlore.dev> <50408.patch.fb7abdaea1a0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50408#discussion_r233910682
X-GitHub-Login: c0bw3b
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/instant-messengers/rambox/bare.nix b/pkgs/applications/networking/instant-messengers/rambox/bare.nix
> @@ -3,13 +3,13 @@
>  
>  stdenv.mkDerivation rec {
>    name = "rambox-bare-${version}";
> -  version = "0.6.1";
> +  version = "0.6.2";
>  
>    src = fetchFromGitHub {
>      owner = "saenzramiro";

It would be proper to fetch from the new repo `ramboxapp/community-edition` since https://github.com/saenzramiro/rambox redirects to it anyway.

```shell
$ nix-prefetch-url --type sha256 --unpack https://github.com/ramboxapp/community-edition/archive/0.6.2.tar.gz
unpacking...
path is '/nix/store/xzal00d5qk87wc9cn14kwpn86sqc1mpp-0.6.2.tar.gz'
150vf62cp739l9dgpnksgpkffabs2wi15q217m3nai34irhwzk8m
```
