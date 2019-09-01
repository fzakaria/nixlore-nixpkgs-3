From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] microwindows: init at unstable-2019-05-20
Date: Sun, 01 Sep 2019 19:22:30 +0000
Message-ID: <61837.rc319771959@nixpkgs.nixlore.dev>
In-Reply-To: <61837.patch.890916d817c2@nixpkgs.nixlore.dev>
References: <61837@nixpkgs.nixlore.dev> <61837.patch.890916d817c2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/61837#discussion_r319771959
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/microwindows/default.nix b/pkgs/servers/microwindows/default.nix
> @@ -0,0 +1,54 @@
> [...]
> +  ];
> +
> +  # copy missing binaries
> +  postInstall = ''
> +    cp bin/* $out/bin
> +  '';
> +
> +  postFixup =

Please be consistent in style and spacing. Specifically:
- -> `postFixup = ''` (same line, like the rest of your code)
- `patchelf` is indented only 1 space instead of 2 above `find`
