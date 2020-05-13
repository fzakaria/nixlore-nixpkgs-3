From: "matthew-piziak" <matthew-piziak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nodePackages.mermaid-cli: init 8.4.8
Date: Wed, 13 May 2020 21:25:10 +0000
Message-ID: <87766.c628254170@nixpkgs.nixlore.dev>
In-Reply-To: <87766@nixpkgs.nixlore.dev>
References: <87766@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/87766#issuecomment-628254170
X-GitHub-Login: matthew-piziak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yeah, quoting it worked, good idea. I got a weird break:
```
> puppeteer@2.1.1 install /nix/store/g6s7rfn7nr2wl56x6i21kz0yjz5n4rqv-node__at_mermaid-js_slash_mermaid-cli-8.4.8/lib/node_modules/@mermaid-js/mermaid-cli/node_modules/puppeteer
> node install.js

ERROR: Failed to download Chromium r722234! Set "PUPPETEER_SKIP_CHROMIUM_DOWNLOAD" env variable to skip download.
{ Error: getaddrinfo ENOTFOUND storage.googleapis.com storage.googleapis.com:443
    at GetAddrInfoReqWrap.onlookup [as oncomplete] (dns.js:56:26)
  -- ASYNC --
    at BrowserFetcher.<anonymous> (/nix/store/g6s7rfn7nr2wl56x6i21kz0yjz5n4rqv-node__at_mermaid-js_slash_mermaid-cli-8.4.8/lib/node_modules/@mermaid-js/mermaid-cli/node_modules/puppeteer/lib/helper.js:111:15)
    at Object.<anonymous> (/nix/store/g6s7rfn7nr2wl56x6i21kz0yjz5n4rqv-node__at_mermaid-js_slash_mermaid-cli-8.4.8/lib/node_modules/@mermaid-js/mermaid-cli/node_modules/puppeteer/install.js:66:16)
    at Module._compile (internal/modules/cjs/loader.js:778:30)
    at Object.Module._extensions..js (internal/modules/cjs/loader.js:789:10)
    at Module.load (internal/modules/cjs/loader.js:653:32)
    at tryModuleLoad (internal/modules/cjs/loader.js:593:12)
    at Function.Module._load (internal/modules/cjs/loader.js:585:3)
    at Function.Module.runMain (internal/modules/cjs/loader.js:831:12)
    at startup (internal/bootstrap/node.js:283:19)
    at bootstrapNodeJSCore (internal/bootstrap/node.js:623:3)
  errno: 'ENOTFOUND',
  code: 'ENOTFOUND',
  syscall: 'getaddrinfo',
  hostname: 'storage.googleapis.com',
  host: 'storage.googleapis.com',
  port: 443 }
npm ERR! code ELIFECYCLE
npm ERR! errno 1
npm ERR! puppeteer@2.1.1 install: `node install.js`
npm ERR! Exit status 1
npm ERR! 
npm ERR! Failed at the puppeteer@2.1.1 install script.
npm ERR! This is probably not a problem with npm. There is likely additional logging output above.

npm ERR! A complete log of this run can be found in:
npm ERR!     /build/.npm/_logs/2020-05-13T21_24_04_713Z-debug.log

builder for '/nix/store/xpy4dxma6qgfxmlajladz5qcl6sc4p34-node__at_mermaid-js_slash_mermaid-cli-8.4.8.drv' failed with exit code 1
cannot build derivation '/nix/store/53n86xg80wv90z0zw03pqangdkw3vgnf-system-path.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/ha8hyqm0qg9ap42layb4in3j6r4rsd3y-nixos-system-mus-20.03.1822.5adf2a6c116.drv': 1 dependencies couldn't be built
error: build of '/nix/store/ha8hyqm0qg9ap42layb4in3j6r4rsd3y-nixos-system-mus-20.03.1822.5adf2a6c116.drv' failed
```
