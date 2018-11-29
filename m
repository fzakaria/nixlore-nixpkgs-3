From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] yaru: init at 18.10.7
Date: Thu, 29 Nov 2018 00:13:15 +0000
Message-ID: <51153.rc237311414@nixpkgs.nixlore.dev>
In-Reply-To: <51153.patch.8dcffb4f2976@nixpkgs.nixlore.dev>
References: <51153@nixpkgs.nixlore.dev> <51153.patch.8dcffb4f2976@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/51153#discussion_r237311414
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/misc/themes/yaru/default.nix b/pkgs/misc/themes/yaru/default.nix
> @@ -0,0 +1,32 @@
> [...]
> +    owner = "ubuntu";
> +    repo = "yaru";
> +    rev = version;
> +    sha256 = "1aryri3jk16yrgrhr6c16lfci16cknra28h4k02kfxb51xx7ih60";
> +  };
> +
> +  nativeBuildInputs = [ meson ninja sassc python3 ];
> +  buildInputs = [ gtk3 ];

```suggestion
  buildInputs = [ gtk3 gnome3.gnome-themes-extra ];
```
I think so because it's in [debian control](https://github.com/ubuntu/yaru/blob/b028423826bf2f2867fba1866f1cb170d4f817af/debian/control#L30)
