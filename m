From: "mythmon" <mythmon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Atom fails to launch with `Module did not self-register
Date: Tue, 12 Jul 2016 16:53:59 +0000
Message-ID: <16888@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/16888
X-GitHub-Login: mythmon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

Atom fails to start correctly. In the Atom developer console, an error "Module did not self-register" is printed, along with a stack trace (below).
### Steps to reproduce

I can reproduce this on my system by running `nix-shell -p atom --pure`, and running Atom from that shell.
## Technical details
- System: NixOS
- Nix version: 1.11.2
- Nixpkgs version: 16.09pre85931.125ffff
## Full traceback
```
Error: Module did not self-register.
    at Error (native)
    at process.module.(anonymous function) [as dlopen] (ATOM_SHELL_ASAR.js:159:20)
    at Object.Module._extensions..node (module.js:450:18)
    at Object.module.(anonymous function) [as .node] (ATOM_SHELL_ASAR.js:170:18)
    at Module.load (module.js:356:32)
    at Function.Module._load (module.js:313:12)
    at Module.require (module.js:366:17)
    at require (/nix/store/miwnxwjzghfqsfzkpqyk35g9lbm6h7di-atom-1.8.0/share/atom/resources/app.asar/src/native-compile-cache.js:50:27)
    at Object.<anonymous> (/nix/store/miwnxwjzghfqsfzkpqyk35g9lbm6h7di-atom-1.8.0/share/atom/resources/app.asar/node_modules/text-buffer/node_modules/pathwatcher/lib/main.js:6:13)
    at Object.<anonymous> (/nix/store/miwnxwjzghfqsfzkpqyk35g9lbm6h7di-atom-1.8.0/share/atom/resources/app.asar/node_modules/text-buffer/node_modules/pathwatcher/lib/main.js:218:4)
    at Module._compile (/nix/store/miwnxwjzghfqsfzkpqyk35g9lbm6h7di-atom-1.8.0/share/atom/resources/app.asar/src/native-compile-cache.js:103:30)
    at Object.defineProperty.value [as .js] (/nix/store/miwnxwjzghfqsfzkpqyk35g9lbm6h7di-atom-1.8.0/share/atom/resources/app.asar/src/compile-cache.js:208:21)
    at Module.load (module.js:356:32)
    at Function.Module._load (module.js:313:12)
    at Module.require (module.js:366:17)
    at require (/nix/store/miwnxwjzghfqsfzkpqyk35g9lbm6h7di-atom-1.8.0/share/atom/resources/app.asar/src/native-compile-cache.js:50:27)
    at Object.<anonymous> (/nix/store/miwnxwjzghfqsfzkpqyk35g9lbm6h7di-atom-1.8.0/share/atom/resources/app.asar/node_modules/text-buffer/lib/text-buffer.js:9:10)
    at Object.<anonymous> (/nix/store/miwnxwjzghfqsfzkpqyk35g9lbm6h7di-atom-1.8.0/share/atom/resources/app.asar/node_modules/text-buffer/lib/text-buffer.js:1482:4)
    at Module._compile (/nix/store/miwnxwjzghfqsfzkpqyk35g9lbm6h7di-atom-1.8.0/share/atom/resources/app.asar/src/native-compile-cache.js:103:30)
    at Object.defineProperty.value [as .js] (/nix/store/miwnxwjzghfqsfzkpqyk35g9lbm6h7di-atom-1.8.0/share/atom/resources/app.asar/src/compile-cache.js:208:21)
    at Module.load (module.js:356:32)
    at Function.Module._load (module.js:313:12)
    at Module.require (module.js:366:17)
    at require (/nix/store/miwnxwjzghfqsfzkpqyk35g9lbm6h7di-atom-1.8.0/share/atom/resources/app.asar/src/native-compile-cache.js:50:27)
    at Object.<anonymous> (/nix/store/miwnxwjzghfqsfzkpqyk35g9lbm6h7di-atom-1.8.0/share/atom/resources/app.asar/src/project.js:18:16)
    at Object.<anonymous> (/nix/store/miwnxwjzghfqsfzkpqyk35g9lbm6h7di-atom-1.8.0/share/atom/resources/app.asar/src/project.js:529:4)
    at Module._compile (/nix/store/miwnxwjzghfqsfzkpqyk35g9lbm6h7di-atom-1.8.0/share/atom/resources/app.asar/src/native-compile-cache.js:103:30)
    at Object.defineProperty.value [as .js] (/nix/store/miwnxwjzghfqsfzkpqyk35g9lbm6h7di-atom-1.8.0/share/atom/resources/app.asar/src/compile-cache.js:208:21)
    at Module.load (module.js:356:32)
    at Function.Module._load (module.js:313:12)
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/16888
