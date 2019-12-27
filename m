From: "azazel75" <azazel75@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] squeezelite: Fix codec libraries loading by using a wrapper
Date: Fri, 27 Dec 2019 21:12:26 +0000
Message-ID: <76587@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/76587
X-GitHub-Login: azazel75
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change
This application really doesn't so much as it is, It's only able to play PCM music. The music encoded with the codecs (flac, mp3, ogg) doesn't work because the corresponding libraries are dynamically loaded at runtime. This  PR fixes the situation by wrapping the executable and defining an LD_LIBRARY_PATH.

To see the problem install the `squeezelite` binary and run the following command:
```
$ squeezelit -c flac,ogg,pcm,mp3 -n squeezender -d all=debug
```
you should see the following lines:
```
...
[22:07:49.481102] load_vorbis:289 dlerror: libvorbisidec.so.1: cannot open shared object file: No such file or directory
[22:07:49.481177] load_flac:266 loaded libFLAC.so.8
[22:07:49.481354] load_mad:366 dlerror: libmad.so.0: cannot open shared object file: No such file or directory
[22:07:49.481389] decode_init:187 include codecs: flac,ogg,pcm,mp3 exclude codecs: 
[22:07:49.481576] discover_server:784 sending discovery
[22:07:49.483470] discover_server:795 got response from: 192.168.1.3:3483
[22:07:49.484691] alsa_open:422 opened device default using format: S32_LE sample rate: 44100 mmap: 0
...
```
###### Things done

- [X] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS linux)
- Built on platform(s)
   - [X] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review wip"`
- [X] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [ ] Ensured that relevant documentation is up to date
- [ ] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

###### Notify maintainers

no maintainers listed  unfortunately...

---
GitHub: https://github.com/NixOS/nixpkgs/pull/76587
base-commit: 435b8862c66833f0437ff14465489edc4c2152ee
