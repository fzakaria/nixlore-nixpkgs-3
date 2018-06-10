From: "pclewis" <pclewis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] openjdk: fix truststore-from-env patch for jdk10
Date: Sun, 10 Jun 2018 00:58:56 +0000
Message-ID: <41776@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41776
X-GitHub-Login: pclewis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change
read-truststore-from-env-jdk10.patch does not work.

storePropName will be jsseDefaultStore if the property isn't present, and jsseDefaultStore is never null, so the branch to use the environment variable will never be taken.

Easy way to test if it is working correctly from shell (should output NONE):
```
echo 'var c = Class.forName("sun.security.ssl.TrustStoreManager$TrustStoreDescriptor"); var ci = c.getDeclaredMethod("createInstance"); var n = c.getDeclaredField("storeName"); ci.setAccessible(true); n.setAccessible(true); System.out.println(n.get(ci.invoke(null)));' | JAVAX_NET_SSL_TRUSTSTORE=NONE jshell -
```
This functionality seems necessary to make clojure work after 5a53b98, because the cert for  https://repo.clojars.org isn't trusted by the included cacerts.

###### Things done

The env var is supposed to be preferred to jssecacerts, so we can use it as the default in the call to System.getProperty instead, and use the null check to fall back on jsseDefaultStore.

- [ ] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS)
- Built on platform(s)
   - [X] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nox --run "nox-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [X] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

---
GitHub: https://github.com/NixOS/nixpkgs/pull/41776
base-commit: 924edffb0c7c32bbfb6f8b155a3338ede5373eb4
