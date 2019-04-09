From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] waifu2x-converter-cpp: init at 5.2.1
Date: Tue, 09 Apr 2019 16:58:06 +0000
Message-ID: <50398.rc273593581@nixpkgs.nixlore.dev>
In-Reply-To: <50398.patch.e26b138632fb@nixpkgs.nixlore.dev>
References: <50398@nixpkgs.nixlore.dev> <50398.patch.e26b138632fb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50398#discussion_r273593581
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/graphics/waifu2x-converter-cpp/default.nix b/pkgs/tools/graphics/waifu2x-converter-cpp/default.nix
> @@ -0,0 +1,32 @@
> [...]
> +    repo = pname;
> +    rev = "v${version}";
> +    sha256 = "1cfab4239zidql7wgn0gprnz0zp6sy2dknxr5pa8vx7c6g6vgh20";
> +  };
> +
> +  preConfigure = ''
> +    mkdir -p $out
> +    cp -r models_rgb $out/

According to https://github.com/DeadSix27/waifu2x-converter-cpp/blob/master/BUILDING.md it looks like this step is only required on MacOS/OSX?

Also, why is this in preConfigure instead of postInstall?
