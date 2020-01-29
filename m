From: "marsam" <marsam@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zenmonitor: init at 1.3
Date: Wed, 29 Jan 2020 09:39:54 +0000
Message-ID: <73815.rc372277153@nixpkgs.nixlore.dev>
In-Reply-To: <73815.patch.fb775ae4723f@nixpkgs.nixlore.dev>
References: <73815@nixpkgs.nixlore.dev> <73815.patch.fb775ae4723f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/73815#discussion_r372277153
X-GitHub-Login: marsam
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/zenmonitor/default.nix b/pkgs/os-specific/linux/zenmonitor/default.nix
> @@ -0,0 +1,28 @@
> [...]
> +  };
> +
> +  buildInputs = [ gtk3 ];
> +  nativeBuildInputs = [ pkgconfig wrapGAppsHook ];
> +
> +  installPhase = ''
> +    PREFIX=$out make install
> +  '';

nitpick, would you mind replacing the `installPhase` with the following:
```nix
makeFlags = [ "PREFIX=${placeholder "out"}" ];
```
