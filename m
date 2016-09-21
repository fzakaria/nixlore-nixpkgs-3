From: "wlhlm" <wlhlm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] Use machinectl shell for nixos-container run/root-login instead of nsenter+su
Date: Wed, 21 Sep 2016 20:42:45 +0000
Message-ID: <18825@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/18825
X-GitHub-Login: wlhlm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Unfortunately, `nsenter`+`su` don't grant the "real" container environment and lead to surprising results where the same command run via a service inside a container fails, but works perfectly fine using `nixos-container run`. See https://github.com/NixOS/nixpkgs/issues/18708#issuecomment-247864660 and https://github.com/NixOS/nixpkgs/issues/18708#issuecomment-248227752 for such a case.

Note, that `machinectl shell` currently prints some boilerplate messages when entering and leaving a container:

```
# machinectl shell vpn
Connected to machine vpn. Press ^] three times within 1s to exit session.
...
Connection to machine vpn terminated.
```

I've submitted systemd/systemd#4196 to get rid of this.
###### Motivation for this change

`machinectl shell` tries hard open a session inside the container that is isolated from its host environment, so it's better suited than the current implementation using `nsenter`+`su`.

https://github.com/systemd/systemd/issues/825#issuecomment-127917622 for more background.

Ref. #18708 
###### Things done
- [x] Tested using `nixos-rebuild test`
- Built on platform(s)
  - [x] NixOS
  - [ ] OS X
  - [ ] Linux
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nox --run "nox-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

---
GitHub: https://github.com/NixOS/nixpkgs/pull/18825
base-commit: f081a1aaf4ec30f953c8c68ce1be9f687179d4e5
