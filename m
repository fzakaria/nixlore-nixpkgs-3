From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] uvcdynctrl: init at 0.2
Date: Wed, 25 Oct 2017 23:05:33 +0000
Message-ID: <30806.rc147010476@nixpkgs.nixlore.dev>
In-Reply-To: <30806.patch.bca26dbc6757@nixpkgs.nixlore.dev>
References: <30806@nixpkgs.nixlore.dev> <30806.patch.bca26dbc6757@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/30806#discussion_r147010476
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/uvcdynctrl/default.nix b/pkgs/os-specific/linux/uvcdynctrl/default.nix
> @@ -0,0 +1,27 @@
> [...]
> +  src = fetchFromGitHub {
> +    owner = "cshorler";
> +    repo = "webcam-tools";
> +    rev = "bee2ef3c9e350fd859f08cd0e6745871e5f55cb9";
> +    sha256 = "0s15xxgdx8lnka7vi8llbf6b0j4rhbjl6yp0qxaihysf890xj73s";
> +  };
> +
> +  nativeBuildInputs = [ cmake pkgconfig libxml2 ];

`libxml2` is declared a native build input?

```console
$ ldd /nix/store/1xjd4bv819nm40aw9xcg1pdy3yjvnc8w-uvcdynctrl-0.2/bin/uvcdynctrl-0.3.0 | grep xml
        libxml2.so.2 => /nix/store/plp8nl7bm74b830q05ncp53x61d7di93-libxml2-2.9.5/lib/libxml2.so.2 (0x00007fc203983000)
```
