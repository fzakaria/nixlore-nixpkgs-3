From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] dnscrypt-proxy2: 2.0.15 -> 2.0.17, add NixOS module
Date: Sat, 13 Oct 2018 08:12:12 +0000
Message-ID: <48289.rc224953260@nixpkgs.nixlore.dev>
In-Reply-To: <48289.patch.7606c28e8dad@nixpkgs.nixlore.dev>
References: <48289@nixpkgs.nixlore.dev> <48289.patch.7606c28e8dad@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48289#discussion_r224953260
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/dnscrypt-proxy/2.x/default.nix b/pkgs/tools/networking/dnscrypt-proxy/2.x/default.nix
> @@ -1,24 +1,19 @@
> [...]
>    goPackagePath = "github.com/jedisct1/dnscrypt-proxy";
>  
> -  src = fetchFromGitHub {
> -    owner = "jedisct1";
> -    repo = "dnscrypt-proxy";
> -    rev = "${version}";
> -    sha256 = "0iwvndk1h550zmwhwablb0smv9n2l51hqbmzj354mcgi6frnx819";
> +  src = fetchzip {

How is this different from `fetchFromGitHub` btw?
