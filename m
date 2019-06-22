From: "Anton-Latukha" <Anton-Latukha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Fix Handbrake build on Darwin by turning off GUI support
Date: Sat, 22 Jun 2019 12:28:01 +0000
Message-ID: <63643.rc296444393@nixpkgs.nixlore.dev>
In-Reply-To: <63643.patch.765cd8c2edb8@nixpkgs.nixlore.dev>
References: <63643@nixpkgs.nixlore.dev> <63643.patch.765cd8c2edb8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/63643#discussion_r296444393
X-GitHub-Login: Anton-Latukha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/video/handbrake/default.nix b/pkgs/applications/video/handbrake/default.nix
> @@ -14,20 +14,31 @@
> [...]
> +  # Darwin-specific
> +  AudioToolbox ? null,
> +  Foundation ? null,
> +  libobjc ? null,
> +  VideoToolbox ? null,
> +  # GTK. This is not available on Darwin, since libappindicator-gtk3 is not
> +  # supported there.
> +  useGtk ? !stdenv.isDarwin, wrapGAppsHook ? null,

Explanation in Pull Request message is quite, sends in a different direction, that it is in the code.

Can you explain adding ```!stdenv.isDarwin``` here.

If I understand correctly, code now says if system is Darwin - then ```!stdenv.isDarwin``` equals ```false```, which disables derivation dependencies:
```nix
{
buildInputs = []
  ++ lib.optionals useGtk [
    glib gtk3 libappindicator-gtk3 libnotify
    gst_all_1.gstreamer gst_all_1.gst-plugins-base dbus-glib udev
    libgudev hicolor-icon-theme
  ];
}
```

And disables GTK:
```nix
(if useGtk          then "--disable-gtk-update-checks" else "--disable-gtk")
```
during build.

Do you want to make Handbrake on macOS headless (in favour of this shows
```nix
(if stdenv.isDarwin then "--disable-xcode"             else ""
```
, which disables GUI build). Or it _somehow_ uses a different GUI toolkit?

You stated that this "Fix handbrake build by adding a dependency on lzma (for all platforms) and adding some Darwin-specific libraries and patches.", it seems quite misleading.

Did you tried to work-around lack of `libappindicator-gtk3` and what were the results?

AFAIR `libappindicator-gtk3` is a tiny functionality and an optional dependency that I kept in closure, I only work in the Linux space. Are you positive that because of GTK build on macOS is not possible and we required to throw away baby with bathwater (of course I also refer to [official build documentation](https://handbrake.fr/docs/en/1.2.0/developer/build-mac.html)?

Sorry for such a long list of remarks and questions, try to provide closer description to changes.

Also:
```nix
# GTK. This is not available on Darwin, since libappindicator-gtk3 is not supported there.
```
Does it mean that this code block is not available, or GTK is not available?

To sum-up:
1. Is `libappindicator-gtk3` is really major required dependency of build on macOS, then we required to make only headless build?
2. Maybe I missed or do not know some information - then please provide more information.
