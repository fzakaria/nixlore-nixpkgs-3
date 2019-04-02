From: "ryantm" <ryantm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] freediag: init at unstable-2019-02-18
Date: Tue, 02 Apr 2019 02:45:20 +0000
Message-ID: <58594.rc271116494@nixpkgs.nixlore.dev>
In-Reply-To: <58594.patch.048b1ea177d5@nixpkgs.nixlore.dev>
References: <58594@nixpkgs.nixlore.dev> <58594.patch.048b1ea177d5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/58594#discussion_r271116494
X-GitHub-Login: ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/freediag/default.nix b/pkgs/applications/misc/freediag/default.nix
> @@ -0,0 +1,29 @@
> [...]
> +    rev = "c33eab1aa1c6840676b12eca9f0cddfdf7506523";
> +    sha256 = "1gg0210rhwlfjx8dqs3ivpxcdvwhn57p228v79zz58ljnlm7766p";
> +  };
> +
> +  nativeBuildInputs = [ cmake pkgconfig ];
> +  buildInputs = [ fltk libGL ];
> +
> +  cmakeFlags = [ "-DBUILD_GUI=1" ];

The upstream maintainer fenugrec recommends dropping this config.
```suggestion

```
