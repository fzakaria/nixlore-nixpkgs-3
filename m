From: "LnL7" <LnL7@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jq: fix darwin build
Date: Sun, 29 Jul 2018 17:09:36 +0000
Message-ID: <44200.rc205980953@nixpkgs.nixlore.dev>
In-Reply-To: <44200.rc205979792@nixpkgs.nixlore.dev>
References: <44200@nixpkgs.nixlore.dev> <44200.rc205979792@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44200#discussion_r205980953
X-GitHub-Login: LnL7
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/jq/default.nix b/pkgs/development/tools/jq/default.nix
> @@ -9,7 +9,7 @@ stdenv.mkDerivation rec {
>      sha256="0g29kyz4ykasdcrb0zmbrp2jqs9kv1wz9swx849i2d1ncknbzln4";
>    };
>  
> -  outputs = [ "bin" "doc" "man" "dev" "lib" "out" ];
> +  outputs = [ "out" "doc" "man" "dev" "lib" ];

Another reason not to do this.

```
$ nix-build -A jq
/nix/store/sxp3lykdfknlxkkp7wr0g4jj2xh5cnlz-jq-1.5-bin
$ ./result/bin/jq
zsh: no such file or directory: ./result/bin/jq
$ ls
default.nix  result-bin
```
