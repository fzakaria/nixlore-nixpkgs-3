From: "abbradar" <abbradar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/3]_[WIP]_Replace_npm2nix_generated_package_set_by_?= =?utf-8?q?a_node2nix_generated_package=E2=80=A6?=
Date: Thu, 01 Sep 2016 18:26:46 +0000
Message-ID: <18151.c244168300@nixpkgs.nixlore.dev>
In-Reply-To: <18151@nixpkgs.nixlore.dev>
References: <18151@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/18151#issuecomment-244168300
X-GitHub-Login: abbradar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I failed to add package `parsoid`, needed for `services.parsoid` on NixOS. Specifically, I've succeeded at adding the package to set but it won't build for me:

```
npm ERR! git clone --template=/tmp/nix-build-node-parsoid-0.5.2.drv-0/.npm/_git-remotes/_templates --mirror https://github.com/tstarling/pegjs.git /tmp/nix-build-node-parsoid-0.5.2.drv-0/.npm/_git-remotes/https-github-com-tstarling-pegjs-git-d153f2a9: undefined
npm ERR! git clone --template=/tmp/nix-build-node-parsoid-0.5.2.drv-0/.npm/_git-remotes/_templates --mirror https://github.com/tstarling/pegjs.git /tmp/nix-build-node-parsoid-0.5.2.drv-0/.npm/_git-remotes/https-github-com-tstarling-pegjs-git-d153f2a9: undefined
npm ERR! fetch failed https://registry.npmjs.org/finalhandler/-/finalhandler-0.4.0.tgz
npm WARN retry will retry, error on last attempt: Error: getaddrinfo ENOTFOUND registry.npmjs.org registry.npmjs.org:443
npm ERR! fetch failed https://registry.npmjs.org/gelf-stream/-/gelf-stream-0.2.4.tg
...
npm ERR! fetch failed https://registry.npmjs.org/diff/-/diff-1.0.7.tgz
npm ERR! fetch failed https://registry.npmjs.org/domino/-/domino-1.0.21.tgz
npm ERR! Linux 4.7.2
npm ERR! argv "/nix/store/j9ikir69s9ilwbspwvbxvr63153wjdin-nodejs-4.4.6/bin/node" "/nix/store/j9ikir69s9ilwbspwvbxvr63153wjdin-nodejs-4.4.6/bin/npm" "--registry" "http://www.example.com" "--nodedir=/nix/store/hg59fk58v19n1wdbldmwf4akmcfpmr5p-node-sources" "--production" "install"
npm ERR! node v4.4.6
npm ERR! npm  v2.15.5
npm ERR! code ENOGIT

npm ERR! not found: git
npm ERR! 
npm ERR! Failed using git.
npm ERR! This is most likely not a problem with npm itself.
npm ERR! Please check if you have git installed and in your PATH.

npm ERR! Please include the following file with any support request:
```
