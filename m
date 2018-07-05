From: "c0deaddict" <c0deaddict@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] pythonPackages.sounddevice: fixed portaudio library path
Date: Thu, 05 Jul 2018 19:19:13 +0000
Message-ID: <43083@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43083
X-GitHub-Login: c0deaddict
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

The path to the portaudio library is patched in sounddevice.py library. Problem is that sounddevice passes the path through a function `_find_library` that will try to find the *relative* library name somewhere on the filesystem. Unfortunately that function doesn't support the *absolute* library path that is patched in, and gives back `None`. Removing the `_find_library` function call resolves this issue.

To replicate this error put below content in a file `default.nix`:
```
with import <nixpkgs> {};

stdenv.mkDerivation rec {
  name = "env";
  env = buildEnv { name = name; paths = buildInputs; };
  builder = builtins.toFile "builder.sh" ''
    source $stdenv/setup; ln -s $env $out
  '';

  buildInputs = [
    portaudio
    python36
    python36Packages.sounddevice
  ];

  shellHook = ''
  '';
}
```
Then in the same directory run `nix-shell --run python3`
```
>>> import sounddevice
Traceback (most recent call last):
  File "<stdin>", line 1, in <module>
  File "/nix/store/ilm5zca38dxnyrsk8q5x91rl93jlzwk0-sounddevice/lib/python3.6/site-packages/sounddevice.py", line 2678, in <module>
    _initialize()
  File "/nix/store/ilm5zca38dxnyrsk8q5x91rl93jlzwk0-sounddevice/lib/python3.6/site-packages/sounddevice.py", line 2634, in _initialize
    _check(_lib.Pa_Initialize(), 'Error initializing PortAudio')
ffi.error: symbol 'Pa_Initialize' not found in library '<None>': python3: undefined symbol: Pa_Initialize
```
###### Things done

- [ ] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nox --run "nox-review wip"`
- [x] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

---
GitHub: https://github.com/NixOS/nixpkgs/pull/43083
base-commit: e73783ae405820ff6fec8b9488d3cc2c0f2cf219
