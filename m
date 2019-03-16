From: "midchildan" <midchildan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] intel-media-sdk: init at 18.4.1
Date: Sat, 16 Mar 2019 17:34:22 +0000
Message-ID: <57758@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/57758
X-GitHub-Login: midchildan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change
These changes allow `ffmpeg` to enable the QSV encoder using `intel-media-sdk`. It requires that `intel-media-driver` is properly configured.

###### Things done

- [ ] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nox --run "nox-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [ ] Assured whether relevant documentation is up to date
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

Tested it works with the following commands:
```console
$ wget https://samples.ffmpeg.org/MPEG2/dvd.mpeg
$ LIBVA_DRIVER_NAME=iHD ffmpeg -y -nostdin -hwaccel qsv -vcodec mpeg2_qsv -i dvd.mpeg -vcodec h264_qsv -preset medium -acodec copy -threads 0 out.mp4
```

---
GitHub: https://github.com/NixOS/nixpkgs/pull/57758
base-commit: 4f7a762d6b0ddcdceac5b90002c8fcf6a6ca6232
