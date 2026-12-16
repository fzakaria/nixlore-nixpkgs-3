From: "daniellaing" <daniellaing@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: kphotoalbum
Date: Wed, 16 Dec 2026 11:53:14 +0000
Message-ID: <603161@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/603161
X-GitHub-Login: daniellaing
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Stable (26.11)

### Steps to reproduce

Build the `kphotoalbum` package:

```
nix build github:NixOS/nixpkgs/nixos-26.11#kphotoalbum
```

### Can Hydra reproduce this build failure?

Yes, Hydra can reproduce this build failure.

### Link to Hydra build job

https://hydra.nixos.org/build/357349983

### Relevant log output

```console
error: Cannot build '/nix/store/pfyx93wappd6pp8za91jwzhsqrsma0lz-kphotoalbum-6.1.0.drv'.
       Reason: builder failed with exit code 2.
       Output paths:
         /nix/store/jdhnqcjkncvm194j11qnxjqqfz85xnga-kphotoalbum-6.1.0
       Last 25 log lines:
       > [ 97%] Building CXX object CMakeFiles/kphotoalbum.dir/Utilities/FastDateTime.cpp.o
       > [ 98%] Building CXX object CMakeFiles/kphotoalbum.dir/Utilities/Timespan.cpp.o
       > [ 98%] Building CXX object CMakeFiles/kphotoalbum.dir/Viewer/VLCDisplay.cpp.o
       > [ 98%] Building CXX object CMakeFiles/kphotoalbum.dir/Viewer/PhononDisplay.cpp.o
       > [100%] Building CXX object CMakeFiles/kphotoalbum.dir/kphotoalbum_autogen/EWIEGA46WW/qrc_kphotoalbum.cpp.o
       > /build/kphotoalbum-6.1.0/Utilities/ToolTip.cpp: In member function ‘virtual void Utilities::ToolTip::pixmapLoaded(ImageManager::ImageRequest*, const QImage&)’:
       > /build/kphotoalbum-6.1.0/Utilities/ToolTip.cpp:63:36: warning: ignoring return value of ‘bool QTemporaryFile::open()’, declared with attribute ‘nodiscard’ [-Wunused-result]
       >    63 |     m_tmpFileForThumbnailView->open();
       >       |     ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~^~
       > In file included from /nix/store/44dmyz96ha7sdj8rvphjvaky701h087p-qtbase-6.12.1/include/QtCore/QTemporaryFile:1,
       >                  from /build/kphotoalbum-6.1.0/Utilities/ToolTip.cpp:16:
       > /nix/store/44dmyz96ha7sdj8rvphjvaky701h087p-qtbase-6.12.1/include/QtCore/qtemporaryfile.h:52:32: note: declared here
       >    52 |     QFILE_MAYBE_NODISCARD bool open() { return open(QIODevice::ReadWrite); }
       >       |                                ^~~~
       > In file included from /build/kphotoalbum-6.1.0/Viewer/PhononDisplay.cpp:35:
       > /nix/store/2n53das4si149z6msi31vsgiyngcfidg-phonon-4.12.0-dev/include/phonon4qt6/phonon/videowidget.h:58:17: error: ‘AspectRatio’ has not been declared
       >    58 |         Q_ENUMS(AspectRatio ScaleMode)
       >       |                 ^~~~~~~~~~~
       > /nix/store/2n53das4si149z6msi31vsgiyngcfidg-phonon-4.12.0-dev/include/phonon4qt6/phonon/videowidget.h:58:38: error: expected ‘;’ at end of member declaration
       >    58 |         Q_ENUMS(AspectRatio ScaleMode)
       >       |                                      ^
       >       |                                       ;
       > make[2]: *** [CMakeFiles/kphotoalbum.dir/build.make:3342: CMakeFiles/kphotoalbum.dir/Viewer/PhononDisplay.cpp.o] Error 1
       > make[1]: *** [CMakeFiles/Makefile2:615: CMakeFiles/kphotoalbum.dir/all] Error 2
       > make: *** [Makefile:139: all] Error 2
       For full logs, run:
         nix log /nix/store/pfyx93wappd6pp8za91jwzhsqrsma0lz-kphotoalbum-6.1.0.drv
```

### Additional context

Also failing on `nixos-unstable` and `master` with the same failure.
 - `nixos-unstable` https://hydra.nixos.org/build/357646024
 - `master` https://hydra.nixos.org/build/357668304

Looks to be related to `phonon` but that build fine.

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.18.58.1-microsoft-standard-WSL2, NixOS, 26.11 (Zokor), 26.11.20261121.2786a2a`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.35.6`
 - nixpkgs: `/nix/store/qbr8hmkwvspln5nbs1qch660cfba6a1z-source`


### Notify maintainers

@peterhoeg

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)


### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+label%3A%220.kind%3A+build+failure%22).
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.
- [x] I assert that I have read the [automation/AI policy](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#automationai-policy) and that this issue report complies with it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/603161
