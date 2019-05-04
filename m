From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] treewide: Add passthru.updateScript to gnome pkgs
Date: Sat, 04 May 2019 14:57:30 +0000
Message-ID: <60198.rc280984462@nixpkgs.nixlore.dev>
In-Reply-To: <60198.patch.06fad89bd606@nixpkgs.nixlore.dev>
References: <60198@nixpkgs.nixlore.dev> <60198.patch.06fad89bd606@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/60198#discussion_r280984462
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/security/polkit-gnome/default.nix b/pkgs/tools/security/polkit-gnome/default.nix
> @@ -20,10 +17,10 @@ in stdenv.mkDerivation rec {
> [...]
> -    '';
> +  '';
>  
>    meta = {
> -    homepage = https://hal.freedesktop.org/docs/PolicyKit/;
> +    homepage = "https://gitlab.gnome.org/Archive/policykit-gnome";
>      description = "A dbus session bus service that is used to bring up authentication dialogs";
>      license = stdenv.lib.licenses.gpl2;

```suggestion
    license = stdenv.lib.licenses.lgpl2Plus;
```

https://gitlab.gnome.org/Archive/policykit-gnome/blob/a0763a246a81188f60b0f9810143e49224dc752f/src/main.c#L5-7

Unfortunately, some of the older packages were not checked very rigorously.
