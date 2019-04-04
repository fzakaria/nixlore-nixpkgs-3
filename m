From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] curseradio: init at 0.2
Date: Thu, 04 Apr 2019 21:01:21 +0000
Message-ID: <58970.rc272366118@nixpkgs.nixlore.dev>
In-Reply-To: <58970.patch.810df3f55c29@nixpkgs.nixlore.dev>
References: <58970@nixpkgs.nixlore.dev> <58970.patch.810df3f55c29@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/58970#discussion_r272366118
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/curseradio/default.nix b/pkgs/applications/audio/curseradio/default.nix
> @@ -0,0 +1,30 @@
> [...]
> +    sha256 = "11bf0jnj8h2fxhpdp498189r4s6b47vy4wripv0z4nx7lxajl88i";
> +  };
> +
> +  propagatedBuildInputs = with python3Packages;
> +  [ requests lxml pyxdg];
> +
> +  postPatch = ''
> +    substituteInPlace curseradio/curseradio.py --replace /usr/bin/mpv ${mpv}/bin/mpv

It's much preferred to make use of a patch for this.

Usually I do
```
patches = [
  (substituteAll {
    src = ./somename.patch;
    inherit mpv;
  }
];
```

The content of the patch should be replacing `/usr` with an environment variable that `substituteAll` can replace.
`@mpv@`

##### [link to example](https://github.com/NixOS/nixpkgs/blob/3e950d584c8186239809e4d101e70e083ea9e9e0/pkgs/applications/video/kazam/fix-paths.patch)
