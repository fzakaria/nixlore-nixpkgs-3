From: "mt-caret" <mt-caret@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: web-ext does not work
Date: Fri, 18 May 2018 02:35:17 +0000
Message-ID: <40271.c390076574@nixpkgs.nixlore.dev>
In-Reply-To: <40271@nixpkgs.nixlore.dev>
References: <40271@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/40271#issuecomment-390076574
X-GitHub-Login: mt-caret
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I just tried adding web-ext to nodePackages_8_x, but got the same error:
```
$ nix-build -A nodePackages_8_x.web-ext
...
$ result/bin/web-ext
/nix/store/msi02d29lp8qcbksj52mynbgpxj0m6lz-node-web-ext-2.6.0/lib/node_modules/web-ext/node_modules/chalk/index.js:72
ansiStyles.color.closeRe = new RegExp(escapeStringRegexp(ansiStyles.color.close), 'g');
                                                                          ^
TypeError: Cannot read property 'close' of undefined
    at Object.<anonymous> (/nix/store/msi02d29lp8qcbksj52mynbgpxj0m6lz-node-web-ext-2.6.0/lib/node_modules/web-ext/node_modules/chalk/index.js:72:75)
    at Module._compile (module.js:652:30)
    at Object.Module._extensions..js (module.js:663:10)
    at Module.load (module.js:565:32)
    at tryModuleLoad (module.js:505:12)
    at Function.Module._load (module.js:497:3)
    at Module.require (module.js:596:17)
    at require (internal/module.js:11:18)
    at Object.<anonymous> (/nix/store/msi02d29lp8qcbksj52mynbgpxj0m6lz-node-web-ext-2.6.0/lib/node_modules/web-ext/node_modules/pino/pretty.js:5:13)
    at Module._compile (module.js:652:30)
```
