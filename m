From: "timokau" <timokau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sympow: init at 1.018.1
Date: Wed, 18 Apr 2018 13:04:38 +0000
Message-ID: <38804.rc182417915@nixpkgs.nixlore.dev>
In-Reply-To: <38804.rc182095530@nixpkgs.nixlore.dev>
References: <38804@nixpkgs.nixlore.dev> <38804.rc182095530@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38804#discussion_r182417915
X-GitHub-Login: timokau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/science/math/sympow/default.nix b/pkgs/development/libraries/science/math/sympow/default.nix
> @@ -0,0 +1,82 @@
> [...]
> +  };
> +
> +  nativeBuildInputs = [
> +    makeWrapper
> +  ];
> +
> +  configurePhase = ''
> +    ./Configure # doesn't take any options

Isn't that only needed when `preConfigure` or `postConfigure` are actually used? Hooks don't use those right?
