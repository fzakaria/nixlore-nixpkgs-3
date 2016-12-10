From: "montag451" <montag451@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: containers: some tests always succeed
Date: Sat, 10 Dec 2016 13:08:56 +0000
Message-ID: <21044@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/21044
X-GitHub-Login: montag451
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Since c37e76b4d2ac59139df8956cc2b1ec6921bea11d `machinectl shell` is used to run commands inside containers instead of `nsenter + su`. However `machinectl shell` does not forward the return code of the command to the caller (see systemd/systemd#4215) so all the tests that use `nixos-container run` always succeed (e.g [container-physical_interfaces.nix](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests/containers-physical_interfaces.nix#L121)). So as long as systemd/systemd#4215 is not solved some tests may succeed when in fact they should have failed.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/21044
