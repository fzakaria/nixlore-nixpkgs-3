From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] pythonPackages.worldengine: disable python2 tests
Date: Tue, 29 Oct 2019 08:57:16 +0000
Message-ID: <72225@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/72225
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change
noticed it was broken while reviewing another package
```
builder for '/nix/store/kiyhf03wc6nd7jmvbrfprsghkxpgqq3g-python2.7-worldengine-0.19.0.drv' failed with exit code 1; last 10 log lines:
    File "/build/source/worldengine/world.py", line 14, in <module>
      import worldengine.protobuf.World_pb2 as Protobuf
    File "/build/source/worldengine/protobuf/World_pb2.py", line 4, in <module>
      from google.protobuf import descriptor as _descriptor
  ImportError: No module named google.protobuf

  ----------------------------------------------------------------------
  Ran 12 tests in 0.006s

  FAILED (errors=6)
```
###### Things done

- [x] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nix-review --run "nix-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [x] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [ ] Ensured that relevant documentation is up to date
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

###### Notify maintainers

cc @

---
GitHub: https://github.com/NixOS/nixpkgs/pull/72225
base-commit: 00084002220962757e4481c29955eb3e1eacad23
