From: "primeos" <primeos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] ffmpeg_4: Enable support for AV1 decoding via dav1d by default
Date: Mon, 12 Aug 2019 13:13:34 +0000
Message-ID: <66527@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/66527
X-GitHub-Login: primeos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is e.g. required for mpv (depends on ffmpeg_4) to play AV1 videos.
Fixes #54990.

But since dav1d is only a AV1 decoder this doesn't support AV1 encoding
as well (that would require an additional dependency on libaom).

TODOs for review:
- [x] should we rename the option to `av1DecodingSupport` (or add `libaom` as well)?
  - Removed the option entirely but made it possible to set `dav1d` to `null`.
- [x] is AV1 decoding relevant enough to enable it by default? The file contains the following note:
```
 * THIS IS A MINIMAL BUILD OF FFMPEG, do not include dependencies unless
 * a build that depends on ffmpeg requires them to be compiled into ffmpeg,
 * see `ffmpeg-full' for an ffmpeg build with all features included.
```
  - Seems to be relevant enough, the AV1 adoption should proceed "rapidly" (hopefully :D).
- [ ] test how well (performance) this works on different platforms. E.g. on my laptop this works pretty well (smooth 1080p playback), but on my older AMD Phenom II X6 1100T CPU this didn't work that well (too many frames dropped and high CPU usage for 1080p, depending on the Video - IIRC it worked better with more frame and tile threads).
  - High bitrate test files can e.g. be found here: http://download.opencontent.netflix.com/?prefix=AV1/Chimera/, I e.g. used:
    - Chimera-AV1-10bit-1920x1080-6191kbps.mp4
    - Chimera-AV1-8bit-1920x1080-6736kbps.mp4
  - [YouTube AV1 Beta Launch Playlist](https://www.youtube.com/playlist?list=PLyqf6gJt7KuHBmeVzZteZUlNUQAVLwrZS)

TODOs:
- [x] created this commit yesterday and forgot that it doesn't only affect `ffmpeg_4` which causes the many rebuilds (IIRC ~2.5k), ~~that might be avoidable (I'll take a look later).~~ -> It affects the other versions because `ifMinVer` evaluates to `null` and therefore changes the list (could avoid this but that wouldn't match the existing file/code structure).
  - Decided to base this on staging.

###### Motivation for this change

###### Things done

- [x] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nix-review --run "nix-review wip"`
- [x] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [ ] Ensured that relevant documentation is up to date
- [ ] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

###### Notify maintainers

cc @

---
GitHub: https://github.com/NixOS/nixpkgs/pull/66527
base-commit: c45a990a5d772bd87e40f999f74b1c8faf9bd07b
