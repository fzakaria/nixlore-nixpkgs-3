From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vnote: init at 2.5
Date: Sun, 26 May 2019 02:55:33 +0000
Message-ID: <61979.rc287580104@nixpkgs.nixlore.dev>
In-Reply-To: <61979.patch.07cac4f9bec7@nixpkgs.nixlore.dev>
References: <61979@nixpkgs.nixlore.dev> <61979.patch.07cac4f9bec7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/61979#discussion_r287580104
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/office/vnote/default.nix b/pkgs/applications/office/vnote/default.nix
> @@ -0,0 +1,56 @@
> [...]
> +    owner = "tamlok";
> +    repo = "vnote";
> +    fetchSubmodules = true;
> +    rev = "8d780bd5898464139e252623ffaccd966e093ff1";
> +    sha256 = "17nl4z1k24wfl18f6fxs2chsmxc2526ckn5pddi2ckirbiwqwm60";
> +  };
> +
> +  installPhase = ''

I'm going to guess if you use `cmake` over `qmake` you can probably get away with fewer manual instead steps, possibly just a `postInstall`.
