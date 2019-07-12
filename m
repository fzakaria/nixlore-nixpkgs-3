From: "aske" <aske@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] Fix virt-manager on non-gnome systems
Date: Fri, 12 Jul 2019 19:29:51 +0000
Message-ID: <64627.rc303119836@nixpkgs.nixlore.dev>
In-Reply-To: <64627.rc303007012@nixpkgs.nixlore.dev>
References: <64627@nixpkgs.nixlore.dev> <64627.rc303007012@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/64627#discussion_r303119836
X-GitHub-Login: aske
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/virtualization/virt-manager/default.nix b/pkgs/applications/virtualization/virt-manager/default.nix
> @@ -25,7 +26,7 @@ python3Packages.buildPythonApplication rec {
>  
>    buildInputs = [
>      libvirt-glib vte dconf gtk-vnc gnome3.adwaita-icon-theme avahi
> -    gsettings-desktop-schemas libosinfo gtk3
> +    gsettings-desktop-schemas libosinfo gtk3 gtksourceview4 librsvg

Unfortunately that would not work as it passes flags to `build_ext` while virtmanager's `setup.py` checks `self.distribution`.

I've managed to make it work via custom `buildPhase`:
```
  buildPhase = ''
    runHook preBuild
    cp ${setuppy} nix_run_setup
    ${python3Packages.python.pythonForBuild.interpreter} nix_run_setup --no-update-icon-cache build_ext bdist_wheel
    runHook postBuild
  '';
```

Maybe we need to add a new `setupPyDistFlags` and modify build phases to include
```
... nix_run_setup ${(lib.concatStringsSep " " setupPyDistFlags)} ... build_ext ...
```

@FRidh What do you think about this? I can make a PR if it's an acceptable change. Would incur mass rebuild though.
