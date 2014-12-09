From: "DamienCassou" <DamienCassou@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Package for the Polari IRC app
Date: Tue, 09 Dec 2014 17:01:57 +0000
Message-ID: <5264.c66317057@nixpkgs.nixlore.dev>
In-Reply-To: <5264@nixpkgs.nixlore.dev>
References: <5264@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/5264#issuecomment-66317057
X-GitHub-Login: DamienCassou
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This new version adds the `XDG_DATA_DIRS` variable to the wrapper. It also packages telepathy_idle, an hidden dependency of polari. The new problem is:
```
$ ./result/bin/polari 

(polari:29369): Gdk-WARNING **: The GDK_NATIVE_WINDOWS environment variable is not supported in GTK3.
See the documentation for gdk_window_ensure_native() on how to get native windows.

(polari:29369): Gjs-WARNING **: JS ERROR: TelepathyGLib.Error: Protocol 'irc' not found on CM 'idle'
ConnectionDetails<._createAccount/<@/nix/store/1vic5bv8ks1lznhqmwxkp4799gb2rw4n-polari-3.12.2/share/polari/js/connections.js:284
start@/nix/store/1vic5bv8ks1lznhqmwxkp4799gb2rw4n-polari-3.12.2/share/polari/js/main.js:8
@<command line>:1
```
It looks like polari can't find telepathy_idle.
