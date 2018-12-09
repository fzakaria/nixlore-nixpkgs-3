From: "andrew-d" <andrew-d@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] openssl_1_1: Add "doc" output to contain HTML documentation
Date: Sun, 09 Dec 2018 09:46:17 +0000
Message-ID: <51776@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/51776
X-GitHub-Login: andrew-d
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change
This prevents cluttering up openssl_1_1.out with many megabytes of
documentation.

Fixes #51659

`nix path-info -S` on all outputs (removes ~4MiB):
```
/nix/store/b0grh9y7jha1bqylys19nhlhgla5c0li-openssl-1.1.1a      	   33366856
/nix/store/ayag935jq2v3f815l71axzixgki36q9s-openssl-1.1.1a-bin  	   99291400
/nix/store/wxzrd0k1y040hkgjcya4s3w59skdd46q-openssl-1.1.1a-debug	  178042592
/nix/store/7r9cmd94zybr6c4d2wyv1j2mkv15mkqc-openssl-1.1.1a-dev  	  100675240
/nix/store/f2v9hm0n6a7yqsim2z84515vsrbk36g0-openssl-1.1.1a-man  	    2991344

/nix/store/hmdb0z6428q3x816c4zcgxkfbl9qmgl0-openssl-1.1.1a      	   29183200
/nix/store/scln0ian29fiph1f31cagzg1j67r8dgm-openssl-1.1.1a-bin  	   95107744
/nix/store/5gkvli9rj2ki07m5bywyksmqdhgc52m8-openssl-1.1.1a-debug	  178042592
/nix/store/z8j2k6anpa7hhw14wx9kvc0if2bzd8wr-openssl-1.1.1a-dev  	   96491584
/nix/store/wjw5mfwzcsfrpkhixc9ghcjsh3rcfz41-openssl-1.1.1a-man  	    2991344
/nix/store/qxsdprn78ci05m386xk320zbblf4kf5v-openssl-1.1.1a-doc  	    4183752
```
###### Things done

- [x] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nox --run "nox-review wip"`
- [x] Tested execution of all binary files (usually in `./result/bin/`)
- [x] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [ ] Assured whether relevant documentation is up to date
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

cc @joachifm

---
GitHub: https://github.com/NixOS/nixpkgs/pull/51776
base-commit: b9d22d3fe83612cd96d59bc5d8fe6a1f434176d6
