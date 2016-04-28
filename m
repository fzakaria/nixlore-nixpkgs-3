From: "obadz" <obadz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Skype crashes when using qt4 built with gcc5.3. qt4-xml-patterns needs to be factored out. (was: Skype crash when starting in 16.03-beta)
Date: Thu, 28 Apr 2016 15:46:54 +0000
Message-ID: <14234.c215472984@nixpkgs.nixlore.dev>
In-Reply-To: <14234@nixpkgs.nixlore.dev>
References: <14234@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/14234#issuecomment-215472984
X-GitHub-Login: obadz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm afraid that splitting QT into multiple pacakges is a big endeavor as it's not clear which `./configure` options enable and disable parts of QT, and which options enable and disable support for things. Also not clear which things need to be supported for which parts…

Coming up with a MECE partition of QT parts would not be easy. Gentoo seems to have done it but looks like there are many pieces:

> assistant designer linguist pixeltool qdbusviewer qt3support qtbearer qtcore qtdbus qtdeclarative qtdemo qtgui qthelp qtmultimedia qtopengl qtopenvg qtphonon qtscript qtsql qtsvg qttest qttranslations qtwebkit qtxmlpatterns

Each with a slew of options. For instance `qtmultimedia`:

``` bash
multilib_src_configure() {
    local myconf=(
        -multimedia -audio-backend
        $(qt_use alsa)
        -no-accessibility -no-qt3support -no-xmlpatterns -no-phonon -no-phonon-backend
        -no-svg -no-webkit -no-script -no-scripttools -no-declarative
        -system-zlib -no-gif -no-libtiff -no-libpng -no-libmng -no-libjpeg -no-openssl
        -no-cups -no-dbus -no-gtkstyle -no-nas-sound -no-opengl
        -no-sm -no-xshape -no-xvideo -no-xsync -no-xinerama -no-xcursor -no-xfixes
        -no-xrandr -no-xrender -no-mitshm -no-fontconfig -no-freetype -no-xinput -no-xkb
    )
    qt4_multilib_src_configure
}
```

Maybe a more realistic goal is just to carve out `xmlpatterns` into a separate build from the main one?
