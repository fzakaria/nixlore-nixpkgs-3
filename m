From: "abbradar" <abbradar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/3] Build all kernel modules for ARM and Aarch64
Date: Thu, 23 Mar 2017 00:16:39 +0000
Message-ID: <24229@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/24229
X-GitHub-Login: abbradar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

Make all kernel modules available for ARM. This includes iptables, accounting (iotop), USB drivers and much more which was absent before.

Also enable initrd in kernel by default (some configurations disable it while we rely on it for most boot sequences excluding containers).

###### Things done

- [ ] Tested using sandboxing
  ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS,
    or option `build-use-sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file)
    on non-NixOS)
- Built on platform(s)
   - [ ] NixOS
   - [ ] macOS
   - [ ] Linux
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nox --run "nox-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

My first approach was to just enable `kernelAutoModules`. However it turned out that a lot of modules is unknown to udev and it's a huge pain to get a board working. You need to figure out manually which storage (MMC in my case) modules you need, how to get USB working, LEDs etc. This would hugely degrade our multiplatformeness if done now.

Therefore I did something else -- we can now specify that we want all options compiled as modules in a kernel, but if a template config (`armv7_multiplatform_defconfig`, for example) specifies that something should be compiled it it would be left as is. This gives us the best of both worlds.

While I have tested this on an ARMv7 board I have _not_ tested it on Aarch44. I expect that since all modules now available it's not needed to compile in network adapter drivers for ThunderX -- but this should be tested.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/24229
base-commit: 94ab4932aee749da8b4045f3611886af88de924d
