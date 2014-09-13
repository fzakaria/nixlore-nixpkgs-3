From: "k0ral" <k0ral@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Unable to build poppler
Date: Sat, 13 Sep 2014 08:22:34 +0000
Message-ID: <4029.c55485437@nixpkgs.nixlore.dev>
In-Reply-To: <4029@nixpkgs.nixlore.dev>
References: <4029@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/4029#issuecomment-55485437
X-GitHub-Login: k0ral
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I tried using `configureFlags = ["--disable-poppler-qt4" "--disable-poppler-qt5"];`, but it doesn't change anything.
I also tried adding the cmake flags  `-DBUILD_QT4_TESTS=OFF -DBUILD_QT5_TESTS=OFF`, which correctly disabled some parts, but for whatever reason, it still builds `poppler-qt4`:
```
building test/perf-test
Linking CXX executable perf-test
[ 82%] Built target perf-test
building qt4/src/CMakeFiles/poppler-qt4.dir/all
building qt4/src/poppler-optcontent.moc
[ 83%] Generating poppler-optcontent.moc
building qt4/src/CMakeFiles/poppler-qt4.dir/depend
Scanning dependencies of target poppler-qt4
building qt4/src/CMakeFiles/poppler-qt4.dir/poppler-annotation.cc.o
[ 83%] Building CXX object qt4/src/CMakeFiles/poppler-qt4.dir/poppler-annotation.cc.o
/home/koral/tmp/nix-build-poppler-glib-0.26.3.drv-16/poppler-0.26.3/qt4/src/poppler-annotation.cc:26:26: fatal error: QtCore/QRegExp: No such file or directory
 #include <QtCore/QRegExp>
                          ^
compilation terminated.
make[2]: *** [qt4/src/CMakeFiles/poppler-qt4.dir/poppler-annotation.cc.o] Error 1
make[1]: *** [qt4/src/CMakeFiles/poppler-qt4.dir/all] Error 2
make: *** [all] Error 2
```
