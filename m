From: "hectorj" <hectorj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/3] zipkin-server: init at 1.28.1
Date: Sun, 09 Jul 2017 12:24:08 +0000
Message-ID: <27257@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/27257
X-GitHub-Login: hectorj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

I need to install a [Zipkin](http://zipkin.io/) server.

###### Things done

- [ ] Tested using sandboxing
  ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS,
    or option `build-use-sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file)
    on non-NixOS)
- Built on platform(s)
   - [ ] NixOS
   - [ ] macOS
   - [x] Linux
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nox --run "nox-review wip"`
- [x] Tested execution of all binary files (usually in `./result/bin/`)
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

Result:

```
result
├── bin
│   └── zipkin-server
└── share
    └── java
        └── zipkin-server-1.28.1-exec.jar
```

I used `makeWrapper` as instructed in https://nixos.org/nixpkgs/manual/#sec-language-java (though not in `installPhase`, as this was not working for some reason).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/27257
base-commit: 88c16a63c6e4355f1e7f78e1727f19a1c8eabee0
