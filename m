From: "Profpatsch" <Profpatsch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] mpv: better script integration (script dependencies)
Date: Thu, 02 Jun 2016 18:15:40 +0000
Message-ID: <15936@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/15936
X-GitHub-Login: Profpatsch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Followup to #14040.

Scripts for mpv are lua files that modify its behaviour.
Some of them require that mpv is built with certain features enabled,
e.g. the convert script in this commit requires encoding support.

Tested by checking whether the convert script outputs the right options for mpv.

There are still three TODOs for this WIP:
- [x] <s>patch out the `scripts` option in the mpv derivation (but: `wrapProgram` is not stack-able, what to do?)</s>
- [x] remove `mpvWithScripts` in favor of the `scripts` argument
- [x] file an upstream bug that scripts are silently ignored in some cases (_c.f._ #14040)
  - done, https://github.com/mpv-player/mpv/issues/3211
- [x] make sure ffmpeg is compiled with the correct options (_c.f._ #15930)
  - will be fixed with #15930

---
GitHub: https://github.com/NixOS/nixpkgs/pull/15936
base-commit: 53bf7e1907830a3d6c6043a272cd4553b2ce3466
