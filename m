From: "thedavidmeister" <thedavidmeister@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] add patchwork
Date: Sun, 07 Apr 2019 12:34:06 +0000
Message-ID: <59111.c480586339@nixpkgs.nixlore.dev>
In-Reply-To: <59111@nixpkgs.nixlore.dev>
References: <59111@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/59111#issuecomment-480586339
X-GitHub-Login: thedavidmeister
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

seems to run ok but there are warnings.

any help debugging would be appreciated!

this on boot:
```
(process:20493): Gtk-WARNING **: 22:25:30.050: Locale not supported by C library.
        Using the fallback 'C' locale.
{ path: '/home/thedavidmeister/.ssb',
  party: true,
  timeout: 0,
  pub: true,
  local: true,
  friends: { dunbar: 150, hops: 2 },
  gossip: { connections: 3 },
  connections: 
   { outgoing: { net: [Array] },
     incoming: { net: [Array], ws: [Array] } },
  timers: { connection: 0, reconnect: 5000, ping: 300000, handshake: 5000 },
  caps: 
   { shs: '1KHLiKZvAvjbY1ziZEHMXawbCEIM6qwjCDm3VYRan/s=',
     sign: null },
  master: [],
  logging: { level: 'notice' },
  port: 8008,
  blobsPort: 8989,
  server: true,
  _: [],
  host: '::',
  ws: { host: '::1', port: 8989, scope: [ 'device' ], transform: 'shs' },
  keys: 
   { curve: 'ed25519',
     public: '8VYZW+U0zbewBQSaKpi1fCTD2cPEbkKy8B6amcy06IY=.ed25519',
     private: null,
     id: '@8VYZW+U0zbewBQSaKpi1fCTD2cPEbkKy8B6amcy06IY=.ed25519' } }
ssb-friends: createFriendStream legacy api used
git-ssb is not installed, or not available in path
Error: listen EADDRINUSE :::8989
    at Object._errnoException (util.js:1024:11)
    at _exceptionWithHostPort (util.js:1046:20)
    at Server.setupListenHandle [as _listen2] (net.js:1351:14)
    at listenInCluster (net.js:1392:12)
    at Server.listen (net.js:1476:7)
    at EventEmitter.emitter.listen (/home/thedavidmeister/.cache/appimage-run/9811e63b0395fab7bf604f9dcd63c60ad91457d1378881365e26ae2aa8c159b4/squashfs-root/app/resources/app.asar/node_modules/pull-ws/server.js:50:14)
    at Object.server (/home/thedavidmeister/.cache/appimage-run/9811e63b0395fab7bf604f9dcd63c60ad91457d1378881365e26ae2aa8c159b4/squashfs-root/app/resources/app.asar/node_modules/scuttlebot/node_modules/multiserver/plugins/ws.js:20:31)
    at Object.server (/home/thedavidmeister/.cache/appimage-run/9811e63b0395fab7bf604f9dcd63c60ad91457d1378881365e26ae2aa8c159b4/squashfs-root/app/resources/app.asar/node_modules/multiserver/compose.js:96:29)
    at /home/thedavidmeister/.cache/appimage-run/9811e63b0395fab7bf604f9dcd63c60ad91457d1378881365e26ae2aa8c159b4/squashfs-root/app/resources/app.asar/node_modules/multiserver/index.js:45:21
    at Array.map (<anonymous>)
ssb-friends: stream legacy api used
ssb-friends: get legacy api used
```
then a lot of this:
```
(ssb-patchwork:20493): dconf-WARNING **: 22:27:31.414: failed to commit changes to dconf: GDBus.Error:org.freedesktop.DBus.Error.ServiceUnknown: The name ca.desrt.dconf was not provided by any .service files

(ssb-patchwork:20493): dconf-WARNING **: 22:27:31.431: failed to commit changes to dconf: GDBus.Error:org.freedesktop.DBus.Error.ServiceUnknown: The name ca.desrt.dconf was not provided by any .service files

(ssb-patchwork:20493): dconf-WARNING **: 22:27:31.445: failed to commit changes to dconf: GDBus.Error:org.freedesktop.DBus.Error.ServiceUnknown: The name ca.desrt.dconf was not provided by any .service files

(ssb-patchwork:20493): dconf-WARNING **: 22:27:31.446: failed to commit changes to dconf: GDBus.Error:org.freedesktop.DBus.Error.ServiceUnknown: The name ca.desrt.dconf was not provided by any .service files

```
