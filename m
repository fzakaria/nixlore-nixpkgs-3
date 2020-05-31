From: "prusnak" <prusnak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libexif: 0.6.21 -> 0.6.22
Date: Sun, 31 May 2020 21:31:33 +0000
Message-ID: <88100.rc432986229@nixpkgs.nixlore.dev>
In-Reply-To: <88100.patch.a31129dc069a@nixpkgs.nixlore.dev>
References: <88100@nixpkgs.nixlore.dev> <88100.patch.a31129dc069a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/88100#discussion_r432986229
X-GitHub-Login: prusnak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/libexif/default.nix b/pkgs/development/libraries/libexif/default.nix
> @@ -1,38 +1,17 @@
> [...]
> -      name = "CVE-2019-9278.patch";
> -      url = "https://github.com/libexif/libexif/commit/75aa73267fdb1e0ebfbc00369e7312bac43d0566.patch";
> -      sha256 = "10ikg33mips5zq9as7l9xqnyzbg1wwr4sw17517nzf4hafjpasrj";
> -    })
> -  ];
> -
> -  buildInputs = [ gettext ];
> +  nativeBuildInputs = [ autoreconfHook gettext  ];

```suggestion
  nativeBuildInputs = [ autoreconfHook gettext ];
```
