From: "rzetterberg" <rzetterberg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] godot: init at 2.1.1-stable
Date: Thu, 05 Jan 2017 20:58:22 +0000
Message-ID: <21689@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/21689
X-GitHub-Login: rzetterberg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Adds the [godot engine](https://godotengine.org/) at the latest stable version.

This package builds the engine and the editor.

Since this is a fairly large C++ project I have added `enableParallelBuilding = true;` to speed up the build.

Using `nix.buildCores = 4;` on my computer that has a [i5 760](http://www.cpubenchmark.net/cpu.php?cpu=Intel%20Core%20i5-760%20%40%202.80GHz) the whole build took:

```
/nix/store/l0si3mbcacrhq9hz922qw2f8c9cr0y5g-godot-2.1.1-stable

real    7m41.175s
user    0m0.323s
sys     0m0.084s
```

Here's a short screencast of me opening the binary inside the `result/bin` dir after running `nix-build`:

![godot](https://cloud.githubusercontent.com/assets/766350/21697211/9a264264-d391-11e6-89ba-48f86107a8cc.gif)

In the screencast I open the example project Minesweeper that I downloaded via the interface earlier. I then run the project and fail at sweeping all the mines.

###### Things done

- [ ] Tested using sandboxing
  ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS,
    or option `build-use-sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file)
    on non-NixOS)
- Built on platform(s)
   - [X] NixOS unstable (17.03pre96677.7926e75) x86_64
   - [ ] macOS
   - [ ] Linux
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nox --run "nox-review wip"`
- [X] Tested execution of all binary files (usually in `./result/bin/`)
- [X] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/21689
base-commit: 74a97421ceaaa609ba94835d7d9a7f25bc592fe6
