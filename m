From: "Profpatsch" <Profpatsch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] jq: 1.5 -> 1.6 (!!!!)
Date: Fri, 02 Nov 2018 23:02:49 +0000
Message-ID: <49649.rc230530217@nixpkgs.nixlore.dev>
In-Reply-To: <49649.patch.f387d757c506@nixpkgs.nixlore.dev>
References: <49649@nixpkgs.nixlore.dev> <49649.patch.f387d757c506@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49649#discussion_r230530217
X-GitHub-Login: Profpatsch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/jq/default.nix b/pkgs/development/tools/jq/default.nix
> @@ -2,48 +2,25 @@
> [...]
>    src = fetchurl {
>      url="https://github.com/stedolan/jq/releases/download/jq-${version}/jq-${version}.tar.gz";
> -    sha256="0g29kyz4ykasdcrb0zmbrp2jqs9kv1wz9swx849i2d1ncknbzln4";
> +    sha256="1a76f46a652i2g333kfvrl6mp2w7whf6h1yly519izg4y967h9cn";
>    };
>  
> -  outputs = [ "bin" "doc" "man" "dev" "lib" "out" ];
> +  outputs = [ "out" "doc" "man" "dev" "lib" ];

`bin` should be the first output, the original was as intended.
