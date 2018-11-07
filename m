From: "peterhoeg" <peterhoeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] quaternion: 0.0.9.2 -> 0.0.9.3
Date: Wed, 07 Nov 2018 06:34:49 +0000
Message-ID: <49318.c436519393@nixpkgs.nixlore.dev>
In-Reply-To: <49318@nixpkgs.nixlore.dev>
References: <49318@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49318#issuecomment-436519393
X-GitHub-Login: peterhoeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Here you go:
```
[Switching to Thread 0x7fffcb2a8700 (LWP 30491)]                                                                                             [3/57]
0x00007ffff69ff5ba in ?? () from /nix/store/b9hcxdqrrf931d41553xzqwjbc77g6ns-qtdeclarative-5.11.1/lib/libQt5Qml.so.5
(gdb) bt
#0  0x00007ffff69ff5ba in ?? () from /nix/store/b9hcxdqrrf931d41553xzqwjbc77g6ns-qtdeclarative-5.11.1/lib/libQt5Qml.so.5
#1  0x00007ffff6a021d4 in ?? () from /nix/store/b9hcxdqrrf931d41553xzqwjbc77g6ns-qtdeclarative-5.11.1/lib/libQt5Qml.so.5
#2  0x00007ffff6a0236d in ?? () from /nix/store/b9hcxdqrrf931d41553xzqwjbc77g6ns-qtdeclarative-5.11.1/lib/libQt5Qml.so.5
#3  0x00007ffff69fda47 in ?? () from /nix/store/b9hcxdqrrf931d41553xzqwjbc77g6ns-qtdeclarative-5.11.1/lib/libQt5Qml.so.5
#4  0x00007ffff6b32993 in ?? () from /nix/store/b9hcxdqrrf931d41553xzqwjbc77g6ns-qtdeclarative-5.11.1/lib/libQt5Qml.so.5
#5  0x00007ffff6b391bd in ?? () from /nix/store/b9hcxdqrrf931d41553xzqwjbc77g6ns-qtdeclarative-5.11.1/lib/libQt5Qml.so.5
#6  0x00007ffff6b306ec in QQmlDataBlob::tryDone() () from /nix/store/b9hcxdqrrf931d41553xzqwjbc77g6ns-qtdeclarative-5.11.1/lib/libQt5Qml.so.5
#7  0x00007ffff6b3094e in QQmlTypeLoader::setData(QQmlDataBlob*, QQmlDataBlob::SourceCodeData const&) ()
   from /nix/store/b9hcxdqrrf931d41553xzqwjbc77g6ns-qtdeclarative-5.11.1/lib/libQt5Qml.so.5
#8  0x00007ffff6b3119a in QQmlTypeLoader::setData(QQmlDataBlob*, QString const&) ()
   from /nix/store/b9hcxdqrrf931d41553xzqwjbc77g6ns-qtdeclarative-5.11.1/lib/libQt5Qml.so.5
#9  0x00007ffff6b320bb in QQmlTypeLoader::loadThread(QQmlDataBlob*) ()
   from /nix/store/b9hcxdqrrf931d41553xzqwjbc77g6ns-qtdeclarative-5.11.1/lib/libQt5Qml.so.5
#10 0x00007ffff6b4428c in void QQmlTypeLoader::doLoad<PlainLoader>(PlainLoader const&, QQmlDataBlob*, QQmlTypeLoader::Mode) ()
   from /nix/store/b9hcxdqrrf931d41553xzqwjbc77g6ns-qtdeclarative-5.11.1/lib/libQt5Qml.so.5
#11 0x00007ffff6b32266 in QQmlTypeLoader::load(QQmlDataBlob*, QQmlTypeLoader::Mode) ()
   from /nix/store/b9hcxdqrrf931d41553xzqwjbc77g6ns-qtdeclarative-5.11.1/lib/libQt5Qml.so.5
#12 0x00007ffff6b33c00 in QQmlTypeLoader::getType(QUrl const&, QQmlTypeLoader::Mode) ()
   from /nix/store/b9hcxdqrrf931d41553xzqwjbc77g6ns-qtdeclarative-5.11.1/lib/libQt5Qml.so.5
#13 0x00007ffff6b360f0 in ?? () from /nix/store/b9hcxdqrrf931d41553xzqwjbc77g6ns-qtdeclarative-5.11.1/lib/libQt5Qml.so.5
#14 0x00007ffff6b36499 in ?? () from /nix/store/b9hcxdqrrf931d41553xzqwjbc77g6ns-qtdeclarative-5.11.1/lib/libQt5Qml.so.5
#15 0x00007ffff6b309f9 in QQmlTypeLoader::setData(QQmlDataBlob*, QQmlDataBlob::SourceCodeData const&) ()
   from /nix/store/b9hcxdqrrf931d41553xzqwjbc77g6ns-qtdeclarative-5.11.1/lib/libQt5Qml.so.5
#16 0x00007ffff6b3119a in QQmlTypeLoader::setData(QQmlDataBlob*, QString const&) ()
   from /nix/store/b9hcxdqrrf931d41553xzqwjbc77g6ns-qtdeclarative-5.11.1/lib/libQt5Qml.so.5
#17 0x00007ffff6b320bb in QQmlTypeLoader::loadThread(QQmlDataBlob*) ()
   from /nix/store/b9hcxdqrrf931d41553xzqwjbc77g6ns-qtdeclarative-5.11.1/lib/libQt5Qml.so.5
#18 0x00007ffff6b4428c in void QQmlTypeLoader::doLoad<PlainLoader>(PlainLoader const&, QQmlDataBlob*, QQmlTypeLoader::Mode) ()
   from /nix/store/b9hcxdqrrf931d41553xzqwjbc77g6ns-qtdeclarative-5.11.1/lib/libQt5Qml.so.5
#19 0x00007ffff6b32266 in QQmlTypeLoader::load(QQmlDataBlob*, QQmlTypeLoader::Mode) ()
   from /nix/store/b9hcxdqrrf931d41553xzqwjbc77g6ns-qtdeclarative-5.11.1/lib/libQt5Qml.so.5
#20 0x00007ffff6b33c00 in QQmlTypeLoader::getType(QUrl const&, QQmlTypeLoader::Mode) ()
   from /nix/store/b9hcxdqrrf931d41553xzqwjbc77g6ns-qtdeclarative-5.11.1/lib/libQt5Qml.so.5
#21 0x00007ffff6b360f0 in ?? () from /nix/store/b9hcxdqrrf931d41553xzqwjbc77g6ns-qtdeclarative-5.11.1/lib/libQt5Qml.so.5
#22 0x00007ffff6b36499 in ?? () from /nix/store/b9hcxdqrrf931d41553xzqwjbc77g6ns-qtdeclarative-5.11.1/lib/libQt5Qml.so.5
#23 0x00007ffff6b309f9 in QQmlTypeLoader::setData(QQmlDataBlob*, QQmlDataBlob::SourceCodeData const&) ()
   from /nix/store/b9hcxdqrrf931d41553xzqwjbc77g6ns-qtdeclarative-5.11.1/lib/libQt5Qml.so.5
#24 0x00007ffff6b3119a in QQmlTypeLoader::setData(QQmlDataBlob*, QString const&) ()
   from /nix/store/b9hcxdqrrf931d41553xzqwjbc77g6ns-qtdeclarative-5.11.1/lib/libQt5Qml.so.5
#25 0x00007ffff6b320bb in QQmlTypeLoader::loadThread(QQmlDataBlob*) ()


```
