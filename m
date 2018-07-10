From: "cocreature" <cocreature@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [package request] lollypop-portal
Date: Tue, 10 Jul 2018 18:31:57 +0000
Message-ID: <43292.c403922678@nixpkgs.nixlore.dev>
In-Reply-To: <43292@nixpkgs.nixlore.dev>
References: <43292@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/43292#issuecomment-403922678
X-GitHub-Login: cocreature
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I played around with this and it looks like I got it work with the following (at least to the point that the menu item for editing tags shows up and I can launch a tag editor using it):

```
      lollypop-portal = stdenv.mkDerivation rec {
        version = "0.9.7";
        name = "lollypop-portal-${version}";

        src = fetchgit {
          url = "https://gitlab.gnome.org/gnumdk/lollypop-portal.git";
          rev = "refs/tags/${version}";
          sha256 = "0rn5xmh6391i9l69y613pjad3pzdilskr2xjfcir4vpk8wprvph3";
        };

        nativeBuildInputs = with python36Packages; [
          gobjectIntrospection
          meson
          ninja
          pkgconfig
          wrapGAppsHook
          wrapPython
        ];

        buildInputs = with gst_all_1; [
          gtk3
          gst-plugins-base
        ];

        pythonPath = with python36Packages; [
          pygobject3
        ];

        postFixup = ''
          wrapPythonProgramsIn $out/libexec "$pythonPath";
        '';
      };
```

which I added to `systemPackages`. However, I don’t feel nearly confident enough enough that I did things properly and got all the dependencies right, so I’m not going to submit it for now but hopefully it’ll prove helpful for whoever does get around to doing that.
