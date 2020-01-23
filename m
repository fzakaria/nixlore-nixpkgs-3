From: "andrew-d" <andrew-d@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixosTests.networkingProxy: port to Python
Date: Thu, 23 Jan 2020 00:16:38 +0000
Message-ID: <78239.rc369875300@nixpkgs.nixlore.dev>
In-Reply-To: <78239.rc369420692@nixpkgs.nixlore.dev>
References: <78239@nixpkgs.nixlore.dev> <78239.rc369420692@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/78239#discussion_r369875300
X-GitHub-Login: andrew-d
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/networking-proxy.nix b/nixos/tests/networking-proxy.nix
> @@ -66,46 +66,46 @@ in import ./make-test.nix ({ pkgs, ...} : {
> [...]
> +      machine3.succeed("env | grep -i no_proxy | grep 131415")
> +      machine3.succeed("su - alice -c 'env | grep -i http_proxy | grep 123'")
> +      machine3.succeed("su - alice -c 'env | grep -i https_proxy | grep 456'")
> +      machine3.succeed("su - alice -c 'env | grep -i rsync_proxy | grep 789'")
> +      machine3.succeed("su - alice -c 'env | grep -i ftp_proxy | grep 101112'")
> +      machine3.succeed("su - alice -c 'env | grep -i no_proxy | grep 131415'")
>  
>        # set default proxy option + some other specifics

Done!
