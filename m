From: "peterhoeg" <peterhoeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] kdeconnect: [WIP/RFC] let dbus activate via systemd
Date: Mon, 17 Oct 2016 10:57:42 +0000
Message-ID: <19622@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/19622
X-GitHub-Login: peterhoeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

This is proof of concept and VERY much open to comments.

The next version of systemd will give us the standard targets for launching the entire graphical session using systemd, but we can (and I have here) been taking advantage of having dbus launch dbus activated services via systemd instead of doing it directly.

It will give us 3 immediate benefits:
1. A dead dbus daemon no longer means a messed up desktop. Since it triggers systemd to spawn the service, they are not direct children of dbus and thus survive the dbus process dying.
2. Auto-spawn if they get killed - I used this a lot when xembedsniproxy was in early stages and quite crashy.
3. Resource management for something like "baloo" where it is very nice to be able to down prioritize both CPU and IO.

In order to have dbus spawn the processes via systemd, we need to make the following changes:
1. the dbus service file for each service needs to be augmented with "systemdservice=name-of-service.service"
2. create a service file each service
3. create an alias for the dbus activatable service

Item 3 is technically not necessary, but simply to play nice with how other distributions are doing it.

This PR implements items 1 to 3 for kdeconnect in a very non-reusable and naive way, but as mentioned this is simply proof of concept.

I have used kdeconnect for this experiment as there is nothing else that depends on this, but I have tried with both kwallet and baloo here using the same approach and they work fine. They just require a rebuild of the entire KDE environment.

cc: @ttuegel @fridh @groxxda
###### Things done
- [X] Tested using sandboxing
  ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS,
    or option `build-use-sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file)
    on non-NixOS)
- Built on platform(s)
  - [X] NixOS
  - [ ] OS X
  - [ ] Linux
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nox --run "nox-review wip"`
- [X] Tested execution of all binary files (usually in `./result/bin/`)
- [X] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

---
GitHub: https://github.com/NixOS/nixpkgs/pull/19622
base-commit: 88c16a63c6e4355f1e7f78e1727f19a1c8eabee0
