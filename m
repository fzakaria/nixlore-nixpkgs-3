From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] prusa-slicer: 2.1.1 -> 2.2.0
Date: Tue, 31 Mar 2020 09:42:34 +0000
Message-ID: <82551.rc400778301@nixpkgs.nixlore.dev>
In-Reply-To: <82551.patch.bbce57b1431f@nixpkgs.nixlore.dev>
References: <82551@nixpkgs.nixlore.dev> <82551.patch.bbce57b1431f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/82551#discussion_r400778301
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/prusa-slicer/default.nix b/pkgs/applications/misc/prusa-slicer/default.nix
> @@ -74,6 +76,11 @@ stdenv.mkDerivation rec {
>      cp "$desktopItem"/share/applications/* "$out/share/applications/"
>    '';
>  
> +  preFixup = stdenv.lib.optionalString stdenv.isLinux ''
> +    wrapProgram $out/bin/prusa-slicer \
> +      --prefix LD_LIBRARY_PATH : "${systemd.lib}/lib"

If you add systemd to the `buildInputs` and also set

```
# prusa-slicer uses dlopen on `libudev.so` at runtime
NIX_LDFLAGS = "-ludev";
```

then you can force link `libudev` into `prusa-slicer` and make it also available to `dlopen`.
This generally causes less problems than `LD_LIBRARY_PATH` because the latter one is also inherited by child processes that might be linked against incompatible libraries.
