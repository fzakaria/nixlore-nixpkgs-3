From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] alloy: add alloy5 and take maintainership
Date: Mon, 24 Sep 2018 08:50:11 +0000
Message-ID: <47262.rc219765160@nixpkgs.nixlore.dev>
In-Reply-To: <47262.patch.460c015dee84@nixpkgs.nixlore.dev>
References: <47262@nixpkgs.nixlore.dev> <47262.patch.460c015dee84@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47262#discussion_r219765160
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/alloy/default.nix b/pkgs/development/tools/alloy/default.nix
> @@ -1,58 +1,78 @@
> [...]
> +    };
>  
> -  phases = [ "installPhase" ];
> +    buildInputs = [ jre ];
>  
> -  installPhase = ''
> -    jar=$out/share/alloy/alloy${version}.jar
> +    phases = [ "installPhase" ];

I would rather not override these phases as it gives users to apply custom modifications when overriding the package.
