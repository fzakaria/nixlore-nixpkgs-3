From: "JohnAZoidberg" <JohnAZoidberg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gopro: init at 1.0
Date: Tue, 30 Jul 2019 23:10:00 +0000
Message-ID: <65607.rc308981108@nixpkgs.nixlore.dev>
In-Reply-To: <65607.patch.5b30a10a0c1b@nixpkgs.nixlore.dev>
References: <65607@nixpkgs.nixlore.dev> <65607.patch.5b30a10a0c1b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/65607#discussion_r308981108
X-GitHub-Login: JohnAZoidberg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/video/gopro/default.nix b/pkgs/tools/video/gopro/default.nix
> @@ -0,0 +1,35 @@
> [...]
> +  };
> +
> +  nativeBuildInputs = [ makeWrapper ];
> +
> +  installPhase = ''
> +    mkdir -p $out/bin
> +    chmod +x gopro
> +    cp gopro $out/bin

`install -Dm755 gopro -t $out/bin` should do the same as all of the above three lines.
