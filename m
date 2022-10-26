From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xrdp: 0.9.9 -> 0.9.12, refactor
Date: Wed, 26 Oct 2022 23:13:55 +0000
Message-ID: <83922.rc1006263732@nixpkgs.nixlore.dev>
In-Reply-To: <83922.patch.d68135c80333@nixpkgs.nixlore.dev>
References: <83922@nixpkgs.nixlore.dev> <83922.patch.d68135c80333@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/83922#discussion_r1006263732
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/remote/xrdp/default.nix b/pkgs/applications/networking/remote/xrdp/default.nix
> @@ -1,105 +1,95 @@
> [...]
> +    # patch to allow to specify runtime config
> +    (fetchpatch {
> +      url = "https://github.com/xtruder/xrdp/commit/fd437b3500d763bb1a9958aefa9506fa363530ea.patch";
> +      sha256 = "1xijqpvp7mzzwcja2mz0nmb5n344zgmx3knnigkfd96y60xf4rj4";
> +    })
> +  ];
> +
> +  nativeBuildInputs = [ pkgconfig autoconf automake which libtool nasm perl ];

```suggestion
  nativeBuildInputs = [ pkg-config autoconf automake which libtool nasm perl ];
```
