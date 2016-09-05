From: "domenkozar" <domenkozar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Remove myEnvFun
Date: Mon, 05 Sep 2016 11:38:14 +0000
Message-ID: <18315@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/18315
X-GitHub-Login: domenkozar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We should remove `myEnvFun` and provide instructions how to replace it for different use cases.

```
$ git grep myEnvFun
pkgs/misc/my-env/default.nix:      sdlEnv = pkgs.myEnvFun {
pkgs/misc/my-env/default.nix:            pkgs.myEnvFun {
pkgs/top-level/all-packages.nix:  myEnvFun = callPackage ../misc/my-env {
```

This has been discussed before and `nix-shell` should be cover the same usecases.

Please state why you use `myEnvFun` if you do so we can provide alternative ways.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/18315
