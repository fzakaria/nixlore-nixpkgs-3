From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] glib: add getSchemaPath, makeSchemaPath
Date: Tue, 27 Aug 2019 11:43:33 +0000
Message-ID: <67488.rc318033668@nixpkgs.nixlore.dev>
In-Reply-To: <67488.patch.8250fcb326d7@nixpkgs.nixlore.dev>
References: <67488@nixpkgs.nixlore.dev> <67488.patch.8250fcb326d7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/67488#discussion_r318033668
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/desktops/gnome-3/extensions/gsconnect/default.nix b/pkgs/desktops/gnome-3/extensions/gsconnect/default.nix
> @@ -18,7 +18,7 @@ stdenv.mkDerivation rec {
>      (substituteAll {
>        src = ./fix-paths.patch;
>        gapplication = "${glib.bin}/bin/gapplication";
> -      mutter_gsettings_path = "${gnome3.mutter}/share/gsettings-schemas/${gnome3.mutter.name}/glib-2.0/schemas";
> +      mutter_gsettings_path = "${glib.getSchemaPath gnome3.mutter}";

```suggestion
      mutter_gsettings_path = glib.getSchemaPath gnome3.mutter;
```
