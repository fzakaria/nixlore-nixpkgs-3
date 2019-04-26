From: "LnL7" <LnL7@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] socat: fix darwin build
Date: Fri, 26 Apr 2019 18:47:01 +0000
Message-ID: <60257.rc279064279@nixpkgs.nixlore.dev>
In-Reply-To: <60257.patch.14e505c6fa73@nixpkgs.nixlore.dev>
References: <60257@nixpkgs.nixlore.dev> <60257.patch.14e505c6fa73@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/60257#discussion_r279064279
X-GitHub-Login: LnL7
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/socat/default.nix b/pkgs/tools/networking/socat/default.nix
> @@ -8,6 +8,8 @@ stdenv.mkDerivation rec {
>      sha256 = "0jnhjijyq74g3wa4ph0am83z6vq7qna7ac0xqjma8s4197z3zmhd";
>    };
>  
> +  patches = stdenv.lib.optional stdenv.isDarwin ./speed-type-fix.patch;

`stdenv.cc.isClang` would be a more correct, but I would personally conditionalize a patches like this one.
