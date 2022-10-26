From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xrdp: 0.9.9 -> 0.9.12, refactor
Date: Wed, 26 Oct 2022 23:14:07 +0000
Message-ID: <83922.rc1006263818@nixpkgs.nixlore.dev>
In-Reply-To: <83922.patch.d68135c80333@nixpkgs.nixlore.dev>
References: <83922@nixpkgs.nixlore.dev> <83922.patch.d68135c80333@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/83922#discussion_r1006263818
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/remote/xrdp/xorgxrdp.nix b/pkgs/applications/networking/remote/xrdp/xorgxrdp.nix
> @@ -0,0 +1,40 @@
> [...]
> +  src = fetchFromGitHub {
> +    owner = "neutrinolabs";
> +    repo = "xorgxrdp";
> +    rev = "v${version}";
> +    sha256 = "0fi9bhvykdkwirgcgm5fgkvdzfn983rk077cwyn95pij4xp4g7qb";
> +  };
> +
> +  nativeBuildInputs = [ pkgconfig autoconf automake which libtool nasm ];

```suggestion
  nativeBuildInputs = [ pkg-config autoconf automake which libtool nasm ];
```
