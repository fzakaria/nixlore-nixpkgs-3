From: "domenkozar" <domenkozar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] heroku: 3.43.16 -> 7.5.7
Date: Mon, 02 Jul 2018 11:51:04 +0000
Message-ID: <42869@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42869
X-GitHub-Login: domenkozar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
$ nix-build -A heroku -I ~/dev
these derivations will be built:
  /nix/store/q29iva8k02b1gzkm63p7g131rjj4nrad-heroku-7.5.7-modules-7.5.7.drv
  /nix/store/nyjs1jjlq5a56jrk6q0adwsai9cl1ggq-heroku-7.5.7.drv
building '/nix/store/q29iva8k02b1gzkm63p7g131rjj4nrad-heroku-7.5.7-modules-7.5.7.drv'...
configuring
building
yarn config v1.8.0
success Set "yarn-offline-mirror" to "/nix/store/j0xn98mmavzazn7q0md8jc9jmfkkrmlp-offline".
Done in 0.03s.
yarn install v1.8.0
[1/4] Resolving packages...
[2/4] Fetching packages...
error An unexpected error occurred: "EACCES: permission denied, unlink '/nix/store/j0xn98mmavzazn7q0md8jc9jmfkkrmlp-offline/semver-5.5.0.tgz'".
info If you think this is a bug, please open a bug report with the information provided in "/build/yarn-error.log".
info Visit https://yarnpkg.com/en/docs/cli/install for documentation about this command.
builder for '/nix/store/q29iva8k02b1gzkm63p7g131rjj4nrad-heroku-7.5.7-modules-7.5.7.drv' failed with exit code 1
cannot build derivation '/nix/store/nyjs1jjlq5a56jrk6q0adwsai9cl1ggq-heroku-7.5.7.drv': 1 dependencies couldn't be built
error: build of '/nix/store/nyjs1jjlq5a56jrk6q0adwsai9cl1ggq-heroku-7.5.7.drv' failed
```
For some reason, yarn is unlinking the symlink which fails since it has no permission to do so.

Best workaround to use heroku seems to be https://github.com/NixOS/nixpkgs/pull/25983#issuecomment-387913836

---
GitHub: https://github.com/NixOS/nixpkgs/pull/42869
base-commit: 1fa2503f9dba814eb23726a25642d2180ce791c3
