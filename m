From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] teams: init at 1.2.00.32451
Date: Wed, 11 Dec 2019 16:43:04 +0000
Message-ID: <75505.c564630644@nixpkgs.nixlore.dev>
In-Reply-To: <75505@nixpkgs.nixlore.dev>
References: <75505@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/75505#issuecomment-564630644
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

When trying to execute this package, It crashes with the following stacktrace :
```
> teams
A JavaScript error occurred in the main process
Uncaught Exception:
Error: libstdc++.so.6: cannot open shared object file: No such file or directory
    at process.module.(anonymous function) [as dlopen] (ELECTRON_ASAR.js:143:31)
    at Object.Module._extensions..node (internal/modules/cjs/loader.js:722:18)
    at Object.module.(anonymous function) [as .node] (ELECTRON_ASAR.js:152:18)
    at Module.load (internal/modules/cjs/loader.js:602:32)
    at tryModuleLoad (internal/modules/cjs/loader.js:541:12)
    at Function.Module._load (internal/modules/cjs/loader.js:533:3)
    at Module.require (internal/modules/cjs/loader.js:640:17)
    at require (/nix/store/w6w2r130ma4aqcn5inxgnvqcjcv5rqzj-teams-1.2.00.32451/opt/teams/resources/app.asar/external/v8-compile-cache/v8-compile-cache.js:173:28)
    at Object.<anonymous> (/nix/store/w6w2r130ma4aqcn5inxgnvqcjcv5rqzj-teams-1.2.00.32451/opt/teams/resources/app.asar/node_modules/native-utils/index.js:1:173)
    at Object.<anonymous> (/nix/store/w6w2r130ma4aqcn5inxgnvqcjcv5rqzj-teams-1.2.00.32451/opt/teams/resources/app.asar/node_modules/native-utils/index.js:3:3)
```
The [slack derivation seems to address this issue at line 50](https://github.com/NixOS/nixpkgs/blob/master/pkgs/applications/networking/instant-messengers/slack/default.nix#L50). I will try to do it locally when I get back from work.
