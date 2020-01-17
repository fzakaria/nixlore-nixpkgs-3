From: "primeos" <primeos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] signal-desktop: use autoPatchelfHook, wrap properly
Date: Fri, 17 Jan 2020 16:18:58 +0000
Message-ID: <77850.r344685342@nixpkgs.nixlore.dev>
In-Reply-To: <77850@nixpkgs.nixlore.dev>
References: <77850@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/77850#pullrequestreview-344685342
X-GitHub-Login: primeos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Rebased on master to resolve a new conflict, since I had to merge https://github.com/NixOS/nixpkgs/pull/77924 first.

The change itself LGTM and should make the code more robust and readable as well, thanks :)

However, unfortunately this seems to break Signal-Desktop on my setup:
```bash
$ signal-desktop
Set Windows Application User Model ID (AUMID) { appUserModelId: 'org.whispersystems.signal-desktop' }
NODE_ENV production
NODE_CONFIG_DIR /nix/store/59r8ddzw0nc1fh6yvyd04rmhi2gnd74j-signal-desktop-1.29.6/lib/Signal/resources/app.asar/config
NODE_CONFIG {}
ALLOW_CONFIG_MUTATIONS undefined
HOSTNAME undefined
NODE_APP_INSTANCE undefined
SUPPRESS_NO_CONFIG_WARNING undefined
userData: /home/michael/.config/Signal
config/get: Successfully read user config file
config/get: Successfully read ephemeral config file
Unhandled Error: Error: libstdc++.so.6: cannot open shared object file: No such file or directory
    at process.func (electron/js2c/asar.js:138:31)
    at process.func [as dlopen] (electron/js2c/asar.js:138:31)
    at Object.Module._extensions..node (internal/modules/cjs/loader.js:828:18)
    at Object.func (electron/js2c/asar.js:138:31)
    at Object.func [as .node] (electron/js2c/asar.js:147:18)
    at Module.load (internal/modules/cjs/loader.js:645:32)
    at Function.Module._load (internal/modules/cjs/loader.js:560:12)
    at Module.require (internal/modules/cjs/loader.js:685:19)
    at require (internal/modules/cjs/helpers.js:16:16)
    at Object.<anonymous> (/nix/store/59r8ddzw0nc1fh6yvyd04rmhi2gnd74j-signal-desktop-1.29.6/lib/Signal/resources/app.asar/node_modules/@journeyapps/sqlcipher/lib/sqlite3.js:4:15)
```
Can you reproduce this error or does it work fine on your system?

**Edit**: I guess `--prefix LD_LIBRARY_PATH : "${stdenv.cc.cc.lib}/lib"` was there to prevent this.
