From: "danbst" <danbst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] pg_similarity: init at 1.0
Date: Sat, 17 Dec 2016 00:14:51 +0000
Message-ID: <21220@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/21220
X-GitHub-Login: danbst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change
Fullfills request at https://github.com/NixOS/nixpkgs/issues/13410

###### Things done

- [ ] Tested using sandboxing
  ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS,
    or option `build-use-sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file)
    on non-NixOS)
- Built on platform(s)
   - [X] NixOS
   - [ ] macOS
   - [ ] Linux
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nox --run "nox-review wip"`
- [X] Tested execution of all binary files (usually in `./result/bin/`)
- [X] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

Here is an automated test to check that `CREATE EXTENSION pg_similarity` works:
```
import <nixpkgs/nixos/tests/make-test.nix> {

  machine = { pkgs, ...}: { 
    services.postgresql.enable = true;
    services.postgresql.package = pkgs.postgresql95;
    services.postgresql.extraPlugins = [
      (pkgs.pg_similarity.override { postgresql = pkgs.postgresql95; })
    ];
    systemd.services.test-postgresql.wantedBy = [ "multi-user.target" ];
    systemd.services.test-postgresql.after = [ "postgresql.service" ];
    systemd.services.test-postgresql.script = ''
      ${pkgs.postgresql95}/bin/psql -c "CREATE EXTENSION pg_similarity" -d postgres
      sleep 100
    '';
  };

  testScript =
    ''
      $machine->start;
      $machine->waitForUnit("test-postgresql.service");
    '';
}
```

---
GitHub: https://github.com/NixOS/nixpkgs/pull/21220
base-commit: 142930113c79a7d5e7099c55e48878dcaedd8469
