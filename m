From: "marsam" <marsam@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Added libvmaf + support for it in ffmpeg-full
Date: Tue, 15 Oct 2019 05:29:53 +0000
Message-ID: <70797.rc334757834@nixpkgs.nixlore.dev>
In-Reply-To: <70797.patch.420f0adca532@nixpkgs.nixlore.dev>
References: <70797@nixpkgs.nixlore.dev> <70797.patch.420f0adca532@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/70797#discussion_r334757834
X-GitHub-Login: marsam
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/libvmaf/default.nix b/pkgs/development/libraries/libvmaf/default.nix
> @@ -0,0 +1,28 @@
> [...]
> +  };
> +
> +  nativeBuildInputs = [ autoconf automake intltool libtool pkgconfig ];
> +  outputs = [ "out" "dev" ];
> +  doCheck = true;
> +
> +  makeFlags = [ "INSTALL_PREFIX=${placeholder "out"}" ];
> +

I think you need to add:
```nix
  postFixup = ''
    substituteInPlace "$dev/lib/pkgconfig/libvmaf.pc" \
      --replace "includedir=/usr/local/include" "includedir=$dev"
  '';
```
for pkgconfig to find libvmaf
