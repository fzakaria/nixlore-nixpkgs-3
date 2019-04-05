From: "matthew-piziak" <matthew-piziak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] add textlint rules and plugins
Date: Fri, 05 Apr 2019 01:34:24 +0000
Message-ID: <54443.c480119523@nixpkgs.nixlore.dev>
In-Reply-To: <54443@nixpkgs.nixlore.dev>
References: <54443@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/54443#issuecomment-480119523
X-GitHub-Login: matthew-piziak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hmm, I don't know how to do either of those things. That is, I do not know how to add a dependency to the `node-packages-v10.json` so that the generation script will pick it up (there appear to be no analogous examples); and I do not know how to use `makeWrapper` or `makeProgram`. @astro can you show me how to do either one?

One thing I did try is, I cloned `textlint`, added the rules to its dependencies, and ran `node2nix` on it directly. However when I run `nix-build -A package`, this always happens on the last dependency:
```
npm ERR! code ENOTFOUND
npm ERR! errno ENOTFOUND
npm ERR! network request to http://www.example.com/@textlint%2fast-node-types failed, reason: getaddrinfo ENOTFOUND www.example.com www.example.com:80
npm ERR! network This is a problem related to network connectivity.
npm ERR! network In most cases you are behind a proxy or have bad network settings.
npm ERR! network
npm ERR! network If you are behind a proxy, please make sure that the
npm ERR! network 'proxy' config is set properly.  See: 'npm help config'

npm ERR! A complete log of this run can be found in:
npm ERR!     /nix/store/iw009dc4rpla6i6gx98fdz22k8kjah28-node-dependencies-textlint-11.2.3/textlint/.npm/_logs/2019-04-05T01_31_17_744Z-debug.log
builder for '/nix/store/nraxcsn2d3lgmnpwzqv6njhilfkmiak3-node-dependencies-textlint-11.2.3.drv' failed with exit code 1
error: build of '/nix/store/nraxcsn2d3lgmnpwzqv6njhilfkmiak3-node-dependencies-textlint-11.2.3.drv' failed
```
