From: "lukateras" <lukateras@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] tracker-miners: switch to meson, some tweaks
Date: Thu, 26 Apr 2018 11:11:09 +0000
Message-ID: <39534.rc184351718@nixpkgs.nixlore.dev>
In-Reply-To: <39534.rc184336697@nixpkgs.nixlore.dev>
References: <39534@nixpkgs.nixlore.dev> <39534.rc184336697@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39534#discussion_r184351718
X-GitHub-Login: lukateras
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/desktops/gnome-3/core/tracker-miners/default.nix b/pkgs/desktops/gnome-3/core/tracker-miners/default.nix
> @@ -51,6 +84,18 @@ in stdenv.mkDerivation rec {
> [...]
> +  postPatch = ''
> +    substituteInPlace src/tracker-extract/10-flac.rule --replace audio/x-flac audio/flac
> +    substituteInPlace src/tracker-extract/meson.build \
> +      --replace tracker_common_dep tracker_miners_common_dep
> +  '';
> +
> +  postFixup = ''
> +    ${glib.dev}/bin/glib-compile-schemas $out/share/gsettings-schemas/${name}/glib-2.0/schemas

Moving to `postInstall` causes this error:

```
Error opening directory “/nix/store/xck0468mbapjd98bg9dvavwx5gfyw80c-tracker-miners-2.0.4/share/gsettings-schemas/tracker-miners-2.0.4/glib-2.0/schemas”: No such file or directory
```

So, this path doesn't exist until `fixupPhase` :-(
