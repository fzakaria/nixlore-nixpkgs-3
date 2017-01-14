From: "abbradar" <abbradar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/4] Allow specifying interface for default gateway
Date: Sat, 14 Jan 2017 02:11:00 +0000
Message-ID: <21875@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/21875
X-GitHub-Login: abbradar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

This is needed for particular network configurations. For example, Hetzner provides me with /64 IPv6 network, but requires to set default gateway `fe80::1`. This won't work if I just set the address because Linux wouldn't know where should it send packets. Specifying the interface explicitly fixes that.

To accomplish this, I turned `networking.defaultGateway{,6}` into a submodule with options `address` and `gateway`. To hold backwards compatibility I introduce new type `coercedTo coercedType coerceFunc finalType`. It allows one to specify either something of `finalType` (merged as is), or `coercedType` (would be converted to `finalType` during merge using `coerceFunc`). For example, option:

```
foo = mkOption {
  type =
    let mySubmodule = {...}: {
      config = {
        value = mkOption {
          type = types.lines;
        };
      };
    };
    in types.coercedTo types.str (x: { value = x; }) (types.submodule mySubmodule);
};
```

`configuration-1.nix`:

```
{
  foo = "value-1";
}
```

`configuration-2.nix`:

```
{
  foo.value = "value2";
}
```

We'd get resulting `foo.value` containing both `"value1"` and `"value2"`.

cc @nbp as the module system author -- this was my first encounter with it and I'm unsure if I've defined `coercedTo` correctly.

###### Things done

- [x] Tested using sandboxing
  ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS,
    or option `build-use-sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file)
    on non-NixOS)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] Linux
- [x] Tested compilation of all pkgs that depend on this change using `nix-shell -p nox --run "nox-review wip"`
- [x] Tested execution of all binary files (usually in `./result/bin/`)
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

---
GitHub: https://github.com/NixOS/nixpkgs/pull/21875
base-commit: 1095d2cc076dcab627c97cb272fc2bcf5814aca3
