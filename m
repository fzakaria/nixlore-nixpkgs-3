From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] postman: 6.3.0 -> 6.7.1
Date: Thu, 17 Jan 2019 10:59:48 +0000
Message-ID: <54101.rc248625253@nixpkgs.nixlore.dev>
In-Reply-To: <54101.patch.a282a5d1d3d7@nixpkgs.nixlore.dev>
References: <54101@nixpkgs.nixlore.dev> <54101.patch.a282a5d1d3d7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/54101#discussion_r248625253
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/web/postman/default.nix b/pkgs/development/web/postman/default.nix
> @@ -2,11 +2,11 @@
> [...]
>    name = "postman-${version}";
> -  version = "6.3.0";
> +  version = "6.7.1";
>  
>    src = fetchurl {
>      url = "https://dl.pstmn.io/download/version/${version}/linux64";
> -    sha256 = "09m511y977478567lc28mhy68b99ssajzhirc1c4anxnvvs7s6fa";
> +    sha256 = "091k51km4lfxlksm8imkr30yli0zzbbajqp0fdk7r6migzm5k960";

I get a different checksum here:

```
hash mismatch in fixed-output derivation '/nix/store/b5lzk1wa0087msx6316wsflfpihr2p24-postman-6.7.1.tar.gz':
  wanted: sha256:091k51km4lfxlksm8imkr30yli0zzbbajqp0fdk7r6migzm5k960
  got:    sha256:1x8jj0xs67wi0qj6x22h54crndml6fl8a128s57v058fyxji6brx
cannot build derivation '/nix/store/rawmx5sbnnam3dr0542c7vbfj0hqz7qr-postman-6.7.1.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/mi4r8llng56aw0ma4qqhz4pvnb755rsx-env.drv': 1 dependencies couldn't be built
```
