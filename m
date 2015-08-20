From: "miah" <miah@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] bundler_HEAD: correct sha mismatch
Date: Thu, 20 Aug 2015 22:38:03 +0000
Message-ID: <9379@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/9379
X-GitHub-Login: miah
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

While trying to install bundix on osx/darwin I ran into a sha mismatch: https://gist.github.com/miah/e2ee1d82096a2e8b5e9c

Thanks to help from @bendlas on irc, I think this may be the resolution.

```
nixpkgs/pkgs/build-support/fetchgit$: ./nix-prefetch-git --url https://github.com/bundler/bundler.git --rev a2343c9eabf5403d8ffcbca4dea33d18a60fc157
...
* [new tag]         v1.9.9     -> v1.9.9
Switched to a new branch 'fetchgit'
git revision is a2343c9eabf5403d8ffcbca4dea33d18a60fc157
git human-readable version is v1.7.9-390-ga2343c9
Commit date is 2015-01-11 17:25:27 -0800
removing `.git'...
hash is f2ad04be4fe01e738ceab0cd03efb73a4a141fa07de02b42304b1f91dde7ca04
path is /nix/store/yg9ygrrf644g5sf9yk7v3n05j05pqnqh-git-export
f2ad04be4fe01e738ceab0cd03efb73a4a141fa07de02b42304b1f91dde7ca04
```

---
GitHub: https://github.com/NixOS/nixpkgs/pull/9379
base-commit: 901dd019de477bbf759d178ad3001b4709d3250b
