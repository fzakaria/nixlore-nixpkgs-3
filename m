From: "chris-martin" <chris-martin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Atom fails to launch with `Module did not self-register
Date: Wed, 07 Sep 2016 21:22:13 +0000
Message-ID: <16888.c245423537@nixpkgs.nixlore.dev>
In-Reply-To: <16888@nixpkgs.nixlore.dev>
References: <16888@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/16888#issuecomment-245423537
X-GitHub-Login: chris-martin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I just hit this after switching from nix channel `16.03` to `16.09`, Atom v1.9.9.

Slightly different trace for me:
```
index.js:62 Error: Module did not self-register.
    at Error (native)
    at process.module.(anonymous function) [as dlopen] (ELECTRON_ASAR.js:158:20)
    at Object.Module._extensions..node (module.js:440:18)
    at Object.module.(anonymous function) [as .node] (ELECTRON_ASAR.js:169:18)
    at Module.load (module.js:357:32)
    at Function.Module._load (module.js:314:12)
    at Module.require (module.js:367:17)
    at require (/nix/store/46kaqnnabrv9v67xysibl3sk3cch2c76-atom-1.9.9/share/atom/resources/app.asar/src/native-compile-cache.js:50:27)
    at Object.<anonymous> (/nix/store/46kaqnnabrv9v67xysibl3sk3cch2c76-atom-1.9.9/share/atom/resources/app.asar/node_modules/text-buffer/node_modules/pathwatcher/lib/main.js:6:13)
    at Object.<anonymous> (/nix/store/46kaqnnabrv9v67xysibl3sk3cch2c76-atom-1.9.9/share/atom/resources/app.asar/node_modules/text-buffer/node_modules/pathwatcher/lib/main.js:218:4)
    at Module._compile (/nix/store/46kaqnnabrv9v67xysibl3sk3cch2c76-atom-1.9.9/share/atom/resources/app.asar/src/native-compile-cache.js:103:30)
    at Object.defineProperty.value [as .js] (/nix/store/46kaqnnabrv9v67xysibl3sk3cch2c76-atom-1.9.9/share/atom/resources/app.asar/src/compile-cache.js:208:21)
    at Module.load (module.js:357:32)
    at Function.Module._load (module.js:314:12)
    at Module.require (module.js:367:17)
    at require (/nix/store/46kaqnnabrv9v67xysibl3sk3cch2c76-atom-1.9.9/share/atom/resources/app.asar/src/native-compile-cache.js:50:27)
    at Object.<anonymous> (/nix/store/46kaqnnabrv9v67xysibl3sk3cch2c76-atom-1.9.9/share/atom/resources/app.asar/node_modules/text-buffer/lib/text-buffer.js:9:10)
    at Object.<anonymous> (/nix/store/46kaqnnabrv9v67xysibl3sk3cch2c76-atom-1.9.9/share/atom/resources/app.asar/node_modules/text-buffer/lib/text-buffer.js:1533:4)
    at Module._compile (/nix/store/46kaqnnabrv9v67xysibl3sk3cch2c76-atom-1.9.9/share/atom/resources/app.asar/src/native-compile-cache.js:103:30)
    at Object.defineProperty.value [as .js] (/nix/store/46kaqnnabrv9v67xysibl3sk3cch2c76-atom-1.9.9/share/atom/resources/app.asar/src/compile-cache.js:208:21)
    at Module.load (module.js:357:32)
    at Function.Module._load (module.js:314:12)
    at Module.require (module.js:367:17)
    at require (/nix/store/46kaqnnabrv9v67xysibl3sk3cch2c76-atom-1.9.9/share/atom/resources/app.asar/src/native-compile-cache.js:50:27)
    at Object.<anonymous> (/nix/store/46kaqnnabrv9v67xysibl3sk3cch2c76-atom-1.9.9/share/atom/resources/app.asar/src/project.js:18:16)
    at Object.<anonymous> (/nix/store/46kaqnnabrv9v67xysibl3sk3cch2c76-atom-1.9.9/share/atom/resources/app.asar/src/project.js:549:4)
    at Module._compile (/nix/store/46kaqnnabrv9v67xysibl3sk3cch2c76-atom-1.9.9/share/atom/resources/app.asar/src/native-compile-cache.js:103:30)
    at Object.defineProperty.value [as .js] (/nix/store/46kaqnnabrv9v67xysibl3sk3cch2c76-atom-1.9.9/share/atom/resources/app.asar/src/compile-cache.js:208:21)
    at Module.load (module.js:357:32)
    at Function.Module._load (module.js:314:12)handleSetupError @ index.js:62window.onload @ index.js:45
```
