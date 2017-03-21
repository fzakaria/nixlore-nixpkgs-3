From: "deepfire" <deepfire@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: qt5base-induced failures in `nixpkgs` master
Date: Tue, 21 Mar 2017 00:03:10 +0000
Message-ID: <24144@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/24144
X-GitHub-Login: deepfire
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

cc @ndowens, who is aware of this struggle in https://github.com/NixOS/nixpkgs/pull/24002#pullrequestreview-27735611 :
```
[ 71%] Building CXX object src/vogleditor/CMakeFiles/vogleditor.dir/vogleditor_qapicalltreemodel.cpp.o
In file included from /nix/store/kbxvxmlc2c0v8z7iwdvqa1pnmsvigykr-qtbase-5.8.0-dev/include/QtGui/qregion.h:49:0,
                 from /nix/store/kbxvxmlc2c0v8z7iwdvqa1pnmsvigykr-qtbase-5.8.0-dev/include/QtGui/qevent.h:45,
                 from /nix/store/kbxvxmlc2c0v8z7iwdvqa1pnmsvigykr-qtbase-5.8.0-dev/include/QtGui/QList:1,
                 from /home/desktop/src/vogl/src/vogleditor/vogleditor_apicalltreeitem.h:29,
                 from /home/desktop/src/vogl/src/vogleditor/vogleditor_qapicalltreemodel.cpp:3 :
/nix/store/kbxvxmlc2c0v8z7iwdvqa1pnmsvigykr-qtbase-5.8.0-dev/include/QtCore/qdatastream.h:48:2  error: #error qdatastream.h must be included before any header file that defines Status
 #error qdatastream.h must be included before any header file that defines Status
  ^
[ 72%] Building CXX object src/vogleditor/CMakeFiles/vogleditor.dir/vogleditor_qbufferexplorer.cpp.o
[ 73%] Building CXX object src/voglreplay/CMakeFiles/vogl.dir/replay_tool_find.cpp.o
In file included from /home/desktop/src/vogl/src/voglcommon/vogl_common.h:47:0,
                 from /home/desktop/src/vogl/src/vogleditor/vogleditor_qapicalltreemodel.h:31,
                 from /home/desktop/src/vogl/src/vogleditor/vogleditor_qapicalltreemodel.cpp:3 :
/nix/store/kbxvxmlc2c0v8z7iwdvqa1pnmsvigykr-qtbase-5.8.0-dev/include/QtCore/qdatastream.h:109:10: error: expected identifier before 'int'
     enum Status {
          ^
In file included from /nix/store/kbxvxmlc2c0v8z7iwdvqa1pnmsvigykr-qtbase-5.8.0-dev/include/QtGui/qregion.h:49:0,
                 from /nix/store/kbxvxmlc2c0v8z7iwdvqa1pnmsvigykr-qtbase-5.8.0-dev/include/QtGui/qevent.h:45,
                 from /nix/store/kbxvxmlc2c0v8z7iwdvqa1pnmsvigykr-qtbase-5.8.0-dev/include/QtGui/QList:1,
                 from /home/desktop/src/vogl/src/vogleditor/vogleditor_apicalltreeitem.h:29,
                 from /home/desktop/src/vogl/src/vogleditor/vogleditor_qapicalltreemodel.cpp:3 :
/nix/store/kbxvxmlc2c0v8z7iwdvqa1pnmsvigykr-qtbase-5.8.0-dev/include/QtCore/qdatastream.h:109:17: error: expected unqualified-id before '{' token
     enum Status {
                 ^
In file included from /home/desktop/src/vogl/src/voglcommon/vogl_common.h:47:0,
                 from /home/desktop/src/vogl/src/vogleditor/vogleditor_qapicalltreemodel.h:31,
                 from /home/desktop/src/vogl/src/vogleditor/vogleditor_qapicalltreemodel.cpp:3 :
/nix/store/kbxvxmlc2c0v8z7iwdvqa1pnmsvigykr-qtbase-5.8.0-dev/include/QtCore/qdatastream.h:222:18: error: expected unqualified-id before 'int'
     QDataStream::Status oldStatus;
                  ^
In file included from /nix/store/kbxvxmlc2c0v8z7iwdvqa1pnmsvigykr-qtbase-5.8.0-dev/include/QtGui/qregion.h:49:0,
                 from /nix/store/kbxvxmlc2c0v8z7iwdvqa1pnmsvigykr-qtbase-5.8.0-dev/include/QtGui/qevent.h:45,
                 from /nix/store/kbxvxmlc2c0v8z7iwdvqa1pnmsvigykr-qtbase-5.8.0-dev/include/QtGui/QList:1,
                 from /home/desktop/src/vogl/src/vogleditor/vogleditor_apicalltreeitem.h:29,
                 from /home/desktop/src/vogl/src/vogleditor/vogleditor_qapicalltreemodel.cpp:3 :
/nix/store/kbxvxmlc2c0v8z7iwdvqa1pnmsvigykr-qtbase-5.8.0-dev/include/QtCore/qdatastream.h: In constructor 'QtPrivate::StreamStateSaver::StreamStateSaver(QDataStream*)':
/nix/store/kbxvxmlc2c0v8z7iwdvqa1pnmsvigykr-qtbase-5.8.0-dev/include/QtCore/qdatastream.h:207:58: error: class 'QtPrivate::StreamStateSaver' does not have any field named 'oldStatus'
     inline StreamStateSaver(QDataStream *s) : stream(s), oldStatus(s->status())
                                                          ^
/nix/store/kbxvxmlc2c0v8z7iwdvqa1pnmsvigykr-qtbase-5.8.0-dev/include/QtCore/qdatastream.h: In destructor 'QtPrivate::StreamStateSaver::~StreamStateSaver()':
/nix/store/kbxvxmlc2c0v8z7iwdvqa1pnmsvigykr-qtbase-5.8.0-dev/include/QtCore/qdatastream.h:214:13: error: 'oldStatus' was not declared in this scope
         if (oldStatus != QDataStream::Ok) {
             ^
/nix/store/kbxvxmlc2c0v8z7iwdvqa1pnmsvigykr-qtbase-5.8.0-dev/include/QtCore/qdatastream.h:214:26: error: 'Ok' is not a member of 'QDataStream'
         if (oldStatus != QDataStream::Ok) {
                          ^
/nix/store/kbxvxmlc2c0v8z7iwdvqa1pnmsvigykr-qtbase-5.8.0-dev/include/QtCore/qdatastream.h: In function 'QDataStream& operator>>(QDataStream&, QList<T>&)':
/nix/store/kbxvxmlc2c0v8z7iwdvqa1pnmsvigykr-qtbase-5.8.0-dev/include/QtCore/qdatastream.h:280:27: error: 'Ok' is not a member of 'QDataStream'
         if (s.status() != QDataStream::Ok) {
                           ^
```
## Technical details

* System: (Description:	SteamOS 2.0)
* Nix version: nix-env (Nix) 1.11.4
* Nixpkgs version: 17.09pre-git

---
GitHub: https://github.com/NixOS/nixpkgs/issues/24144
