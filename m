From: "peterhoeg" <peterhoeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sympow: init at 1.018.1
Date: Tue, 17 Apr 2018 14:36:20 +0000
Message-ID: <38804.rc182095872@nixpkgs.nixlore.dev>
In-Reply-To: <38804.patch.f8fbe0f1571e@nixpkgs.nixlore.dev>
References: <38804@nixpkgs.nixlore.dev> <38804.patch.f8fbe0f1571e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38804#discussion_r182095872
X-GitHub-Login: peterhoeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/science/math/sympow/default.nix b/pkgs/development/libraries/science/math/sympow/default.nix
> @@ -0,0 +1,82 @@
> [...]
> +  ];
> +
> +  configurePhase = ''
> +    ./Configure # doesn't take any options
> +  '';
> +
> +  installPhase = ''
> +    mkdir -p "$out/bin"

you can use ```install``` directly instead of mkdir and cp
