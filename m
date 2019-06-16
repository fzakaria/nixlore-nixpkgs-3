From: "duckfullstop" <duckfullstop@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/6] docker-containers: More container options, and tweaks to launch logic
Date: Sun, 16 Jun 2019 20:32:44 +0000
Message-ID: <63241@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/63241
X-GitHub-Login: duckfullstop
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Extends #55179

###### Motivation for this change
I needed to be able to set some extra flags for my personal server, and instead of adding loads of extra cruft to the `extraFlags` field, I decided to just add new options for them.

The options I have added are 
- `devices` (for device nodes like `/dev/dvb`)
- `hostname` (for when you really need to change the container's internal hostname)
- `labels` (for labelling containers, especially useful with træfik's docker mode)
- `network` (for explicitely defining the primary network to join, see below)

I'm open to suggestions as to whether some of these should be done in a different way, especially with regards to whether `devices` should be an attribute set (though if that's the case, should other similars like `volumes` change as well?).

I've also added some changes to how the container is launched. Previously, systemd called `docker run --rm`, which pulls the image if it doesn't already exist, creates the container, starts it (attached to stdout), then removes it when the container closes.
With my tweaked logic, `docker pull` and `docker create` are now ExecStartPre steps, and `docker start -n` actually launches the container. I feel this is better for a couple of reasons:
- the ExecStart command does one thing and one thing alone, launching the container
- I was experimenting with changes to allow nix-defined software networks, and doing it this way around lets us inject other commands between container creation and container launch, which is mandatory to support this - docker only lets you join containers to _extra_ networks by doing `docker network connect` _after_ the container has been initialised, not _while_ you're creating it. (I'm not ready to commit this support yet, fwiw)


###### Things done

- [x] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nix-review --run "nix-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [ ] Assured whether relevant documentation is up to date
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

---
GitHub: https://github.com/NixOS/nixpkgs/pull/63241
base-commit: 3b1c943d573818a125a06a71e1eb2a82565fad26
