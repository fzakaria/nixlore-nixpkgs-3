From: "erikarvstedt" <erikarvstedt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] Fix Python test driver
Date: Tue, 14 Jan 2020 18:28:39 +0000
Message-ID: <77693@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/77693
X-GitHub-Login: erikarvstedt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Trigger bug that's fixed by `test-driver.py: specify coreutils dependency`:
```
# Run driver with empty PATH.
# Output: "nixos-test-driver: line 2: cat: command not found"
env -i tests="" $(nix-build --no-out-link "nixpkgs/nixos/tests/haka.nix" -A driver)/bin/nixos-test-driver
# remove vde dir
rm -r vde1.ctl
```
Trigger bug that's fixed by `test-driver.py: fix decoding of VM output`:
```
# Fails with UnicodeDecodeError: 'unicodeescape' codec can't decode bytes in position 15-16: truncated \xXX escape
nix-build --no-out-link - <<'EOF'
import nixpkgs/nixos/tests/make-test-python.nix {
  machine.boot.initrd.preDeviceCommands = "echo 'decoding test: \\\\x λ'";
  testScript = ''
    machine.succeed("true")
  '';
}
EOF
```
cc @tfc

---
GitHub: https://github.com/NixOS/nixpkgs/pull/77693
base-commit: 8f1994c2cc27e7ccf6895391ac13738d612d105e
