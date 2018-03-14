From: "mguentner" <mguentner@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: buildRustPackage does not work with private/ssh dependencies
Date: Wed, 14 Mar 2018 19:06:33 +0000
Message-ID: <37010@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/37010
X-GitHub-Login: mguentner
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

If there is a dependency in `Cargo.toml` that is being fetched using ssh like

```
[dependencies.cyberfoo]
git = "ssh://git@example.com/jdoe/cyberfoo"
```

it fails with

```
Caused by:
  failed to authenticate when downloading repository
attempted ssh-agent authentication, but none of the usernames `git` succeeded
Caused by:
  [23/-1] error authenticating: no auth sock variable
```

because cargo is not using the correct ssh settings.

:hankey:  https://github.com/rust-lang/cargo/issues/1851#issuecomment-244166027

:face_with_head_bandage: https://github.com/rust-lang/cargo/issues/1851#issuecomment-359554582

### Steps to reproduce

Have a dependency that is fetched using ssh.

### How to fix

* Add some magic that starts an ssh agent for nixbld during the build

## Technical details

Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the
results.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/37010
