From: "johnramsden" <johnramsden@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] onboard: 1.4.1
Date: Tue, 18 Jul 2017 01:52:36 +0000
Message-ID: <24986.rc127867188@nixpkgs.nixlore.dev>
In-Reply-To: <24986.rc127648655@nixpkgs.nixlore.dev>
References: <24986@nixpkgs.nixlore.dev> <24986.rc127648655@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/24986#discussion_r127867188
X-GitHub-Login: johnramsden
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/onboard/default.nix b/pkgs/applications/misc/onboard/default.nix
> @@ -0,0 +1,134 @@
> [...]
> +  src = fetchurl {
> +    url = "https://launchpad.net/onboard/${majorVersion}/${version}/+download/${name}.tar.gz";
> +    sha256 = "01cae1ac5b1ef1ab985bd2d2d79ded6fc99ee04b1535cc1bb191e43a231a3865";
> +  };
> +
> +  doCheck = false;
> +
> +  propagatedBuildInputs = [

I'm able to get it to build if I put the inputs I had in `propagatedBuildInputs` in `buildInputs`, I then tried wrapping the program with the following:

```
    wrapProgram $out/bin/onboard \
        --prefix "LD_LIBRARY_PATH" : "${stdenv.lib.makeLibraryPath [
                                                        gtk3
                                                        libcanberra_gtk3
                                                        libudev
                                                        bash
                                                        hunspell
                                                        isocodes
                                                        pkgconfig
                                                        xorg.libXtst
                                                        xorg.libxkbfile
                                                        libxkbcommon
                                                        intltool
                                                        python3.pkgs.pycairo
                                                        python3.pkgs.dbus-python
                                                        python3.pkgs.pygobject3
                                                        python3.pkgs.systemd
                                                        python3.pkgs.distutils_extra
                                                        python3.pkgs.pyatspi
                                                        glib ]}"
```

Is that what you meant? When I use the wrapper I get an error saying the argument list is too long, I get the message even when I'm only using a single library in `stdenv.lib.makeLibraryPath`:

```
/nix/store/7qr5cvy0wrgdqw8c21hfd7clbphm0388-onboard-1.4.1/bin/.onboard-wrapped: line 3: /nix/store/7qr5cvy0wrgdqw8c21hfd7clbphm0388-onboard-1.4.1/bin/.onboard-wrapped: Argument list too long
```
Any thoughts?
