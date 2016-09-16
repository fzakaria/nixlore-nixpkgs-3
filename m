From: "abbradar" <abbradar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Parsoid is broken
Date: Fri, 16 Sep 2016 08:57:30 +0000
Message-ID: <18652@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/18652
X-GitHub-Login: abbradar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

After the move to Node2Nix, `nodePackages.parsoid` is no more, which breaks `services.parsoid` on NixOS. I've tried to add it to `pkgs/development/node-modules/node-packages.json` and rebuild but alas, resulting package does not build:

```
npm ERR! git clone --template=/tmp/nix-build-node-parsoid-0.5.2.drv-0/.npm/_git-remotes/_templates --mirror https://github.com/tstarling/pegjs.git /tmp/nix-build-node-parsoid-0.5.2.drv-0/.npm/_git-remotes/https-github-com-tstarling-pegjs-git-d153f2a9: undefined
npm ERR! git clone --template=/tmp/nix-build-node-parsoid-0.5.2.drv-0/.npm/_git-remotes/_templates --mirror https://github.com/tstarling/pegjs.git /tmp/nix-build-node-parsoid-0.5.2.drv-0/.npm/_git-remotes/https-github-com-tstarling-pegjs-git-d153f2a9: undefined
npm ERR! fetch failed https://registry.npmjs.org/domino/-/domino-1.0.21.tgz
npm WARN retry will retry, error on last attempt: Error: getaddrinfo ENOTFOUND registry.npmjs.org registry.npmjs.org:443
npm ERR! fetch failed https://registry.npmjs.org/express/-/express-4.13.3.tgz
npm WARN retry will retry, error on last attempt: Error: getaddrinfo ENOTFOUND registry.npmjs.org registry.npmjs.org:443
...
npm ERR! fetch failed https://registry.npmjs.org/colors/-/colors-1.1.2.tgz
npm ERR! Linux 4.7.2
npm ERR! argv "/nix/store/0wwy5vd1zlny06w268baqgffkjahjqyh-nodejs-4.4.6/bin/node" "/nix/store/0wwy5vd1zlny06w268baqgffkjahjqyh-nodejs-4.4.6/bin/npm" "--registry" "http://www.example.com" "--nodedir=/nix/store/3a63lyriqrkzg6j613zsfsy8q5db76is-node-sources" "--production" "install"
npm ERR! node v4.4.6
npm ERR! npm  v2.15.5
npm ERR! code ENOGIT

npm ERR! not found: git
npm ERR! 
npm ERR! Failed using git.
npm ERR! This is most likely not a problem with npm itself.
npm ERR! Please check if you have git installed and in your PATH.

npm ERR! Please include the following file with any support request:
npm ERR!     /nix/store/f8fcz9fl9y06rc9r1hqpi4vgsxh95s08-node-parsoid-0.5.2/lib/node_modules/parsoid/npm-debug.log
builder for ‘/nix/store/jjlz3ga04al83hvq7c514mmaak67br52-node-parsoid-0.5.2.drv’ failed with exit code 1
error: build of ‘/nix/store/jjlz3ga04al83hvq7c514mmaak67br52-node-parsoid-0.5.2.drv’ failed
```

cc @svanderburg

---
GitHub: https://github.com/NixOS/nixpkgs/issues/18652
