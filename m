From: "emmanuelrosa" <emmanuelrosa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package request: Trilium
Date: Mon, 03 Dec 2018 12:00:32 +0000
Message-ID: <51355.c443686435@nixpkgs.nixlore.dev>
In-Reply-To: <51355@nixpkgs.nixlore.dev>
References: <51355@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/51355#issuecomment-443686435
X-GitHub-Login: emmanuelrosa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Here's a WIP package for the binary distribution. The executable remains to be patched, so it doesn't run yet:

```
{ stdenv, fetchurl, p7zip }:

stdenv.mkDerivation rec {
  name = "trilium-${version}";
  version = "0.24.5";

  phases = [ "unpackPhase" "installPhase" ];

  src = fetchurl {
    url = "https://github.com/zadam/trilium/releases/download/${version}/trilium-linux-x64-${version}.7z";
    sha256 = "0dpkw875k941wkj14r3x86q15da3kjihb4lg4sjxbmhq2gv4jdjv";
  };

  unpackCmd = ''
    ${p7zip}/bin/7zr x $curSrc
  '';

  installPhase = ''
    mkdir -p $out/bin
    mkdir -p $out/usr/share/trilium

    cp -r ./* $out/usr/share/trilium
    ln -s $out/usr/share/trilium/trilium $out/bin/trilium
  '';

  meta = with stdenv.lib; {
    description = "Trilium Notes is a hierarchical note taking application with focus on building large personal knowledge bases.";
    homepage = https://github.com/zadam/trilium;
    license = licenses.agpl3;
    platforms = platforms.linux;
    maintainers = with maintainers; [ emmanuelrosa ];
  };
}
```

`ldd` indicates a number of dependencies need to be declared:
```linux-vdso.so.1 (0x00007fff399db000)
	libffmpeg.so => /nix/store/w45d7jsh0cglkqmc3dw517nlpfyb3q32-trilium-0.24.5/usr/share/trilium/././libffmpeg.so (0x00007f2e4acdc000)
	libdl.so.2 => /nix/store/91xnf4ig5pk80g2y9x02znn5cnfnsjx4-glibc-2.27/lib/libdl.so.2 (0x00007f2e4aad8000)
	libpthread.so.0 => /nix/store/91xnf4ig5pk80g2y9x02znn5cnfnsjx4-glibc-2.27/lib/libpthread.so.0 (0x00007f2e4a8b9000)
	librt.so.1 => /nix/store/91xnf4ig5pk80g2y9x02znn5cnfnsjx4-glibc-2.27/lib/librt.so.1 (0x00007f2e4a6b1000)
	libgobject-2.0.so.0 => not found
	libglib-2.0.so.0 => not found
	libgio-2.0.so.0 => not found
	libnss3.so => not found
	libnssutil3.so => not found
	libsmime3.so => not found
	libnspr4.so => not found
	libgtk-3.so.0 => not found
	libgdk-3.so.0 => not found
	libpangocairo-1.0.so.0 => not found
	libpango-1.0.so.0 => not found
	libatk-1.0.so.0 => not found
	libcairo.so.2 => not found
	libgdk_pixbuf-2.0.so.0 => not found
	libX11.so.6 => not found
	libX11-xcb.so.1 => not found
	libxcb.so.1 => not found
	libXcomposite.so.1 => not found
	libXcursor.so.1 => not found
	libXdamage.so.1 => not found
	libXext.so.6 => not found
	libXfixes.so.3 => not found
	libXi.so.6 => not found
	libXrender.so.1 => not found
	libXtst.so.6 => not found
	libexpat.so.1 => not found
	libuuid.so.1 => not found
	libXrandr.so.2 => not found
	libXss.so.1 => not found
	libasound.so.2 => not found
	libdbus-1.so.3 => not found
	libatk-bridge-2.0.so.0 => not found
	libm.so.6 => /nix/store/91xnf4ig5pk80g2y9x02znn5cnfnsjx4-glibc-2.27/lib/libm.so.6 (0x00007f2e4a31c000)
	libcups.so.2 => not found
	libgcc_s.so.1 => /nix/store/91xnf4ig5pk80g2y9x02znn5cnfnsjx4-glibc-2.27/lib/libgcc_s.so.1 (0x00007f2e4a106000)
	libc.so.6 => /nix/store/91xnf4ig5pk80g2y9x02znn5cnfnsjx4-glibc-2.27/lib/libc.so.6 (0x00007f2e49d52000)
	/lib64/ld-linux-x86-64.so.2 => /nix/store/91xnf4ig5pk80g2y9x02znn5cnfnsjx4-glibc-2.27/lib64/ld-linux-x86-64.so.2 (0x00007f2e51c1a000)
```
