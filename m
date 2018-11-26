From: "bennofs" <bennofs@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: `pkgs.foobar` has no nativeDrv in nixos modules
Date: Mon, 26 Nov 2018 00:41:52 +0000
Message-ID: <51057@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/51057
X-GitHub-Login: bennofs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

When using packages from the `pkgs` arguments of NixOS modules, that package won't have any `nativeDrv` or `crossDrv` (it is not spliced). This has the implication that the following won't work inside NixOS modules when cross compiling:


```
  let customizedFoobar = pkgs.foobar.override { hello = config.mymodule.hello-package };
```

If I set `mymodule.hello-package = pkgs.hello` when using the module, that'll break cross compilation since `foobar` will then get a non-spliced hello as argument (thus `nativeBuildInputs` are not working correctly anymore). In some cases it is possible to work around this by directly using `buildPackages` but that seems ugly. Is there a better solution? Should we make `pkgs` be the spliced `pkgs` in NixOS modules at least?

---
GitHub: https://github.com/NixOS/nixpkgs/issues/51057
