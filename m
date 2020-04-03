From: "colemickens" <colemickens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] obs-v4l2sink: init at unstable-20181012
Date: Fri, 03 Apr 2020 01:41:18 +0000
Message-ID: <84153@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/84153
X-GitHub-Login: colemickens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

If I recall correctly I started this, couldn't get it built, @grahamc got it built, couldn't get it working.

I got it working. YUY2 format, exclusive_caps=1 with v4l2loopback. I flipped the video on hte OBS stage, but I think that Jitsi mirror your local video, so this is probably actually the wrong thing to do.

Here's a screenshot of my Sway desktop being captured in OBS-Studio (specifically, this build: https://github.com/obsproject/obs-studio/pull/2484) and then shown in a Jit.si Meet call.

![output](https://user-images.githubusercontent.com/327028/78315286-68b7ef00-7511-11ea-93cf-c4677034cace.png)

###### Things done

- [x] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS linux)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [ ] Ensured that relevant documentation is up to date
- [ ] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/84153
base-commit: 1c8118caac36497d31b7bc945a4ad0060b759777
