From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nfpm: init at 0.12.0
Date: Wed, 31 Jul 2019 10:12:18 +0000
Message-ID: <65621.rc309141684@nixpkgs.nixlore.dev>
In-Reply-To: <65621.patch.4133064047a8@nixpkgs.nixlore.dev>
References: <65621@nixpkgs.nixlore.dev> <65621.patch.4133064047a8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/65621#discussion_r309141684
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/package-management/nfpm/default.nix b/pkgs/tools/package-management/nfpm/default.nix
> @@ -0,0 +1,22 @@
> [...]
> +    repo = pname;
> +    rev = "v${version}";
> +    sha256 = "090mxkmbfzi3mby18zhrr34fr6vzc7j0r2ss3rjr5lyfgilw1qwr";
> +  };
> +
> +  modSha256 = "02nkqmljb528ppsr2dw2r3rc83j3qmys3a8v0a1z2b4sq2sv1v7w";
> +
> +  meta = with lib; {

~~`platforms` please.~~
Oops... `buildGoModule` already sets that, doesn't it... Sorry!
