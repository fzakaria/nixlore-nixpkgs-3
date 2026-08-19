From: "Letgamer" <Letgamer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Tracking: drop ffmpeg_4
Date: Wed, 19 Aug 2026 16:28:40 +0000
Message-ID: <554358@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/554358
X-GitHub-Login: Letgamer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20260819162840.DU9DB30XzTdMSjZwmDDfDbgnki2JkQJbmn0xiJlCINQ@z>

Let's remove the dedicated ffmpeg_4 dependency and migrate users to the currently maintained FFmpeg package. This reduces the number of parallel FFmpeg versions we need to track and maintain, while avoiding a legacy-specific dependency where newer FFmpeg compatibility is available.

### Action items

- [x] `szurubooru` maintainers: [  ] - https://github.com/NixOS/nixpkgs/pull/554949
- [X] `ndi` maintainers: [ @LostAttractor ] - https://github.com/NixOS/nixpkgs/pull/558084
- [X] `magicq` maintainers: [ @Panakotta00 ] - https://github.com/NixOS/nixpkgs/pull/572437
- [x] `karlyriceditor` maintainers: [ @DPDmancul ] - #554462
- [ ] `friction-graphics` maintainers: [ @socksy ]
- [x] `linphonePackages.mediastreamer2` maintainers: [ @jluttine @Naxdy ]

1. **friction**
We can update this one to ffmpeg_6 as soon as v1.1.0 is released:
https://github.com/friction2d/friction/issues/704#issuecomment-4631236895

2. **mediastreamer2**
It does not look good:
https://github.com/BelledonneCommunications/linphone-sdk/blob/master/mediastreamer2/cmake/FindFFMpeg.cmake#L59
But there is some sort of vendored fallback, maybe we could use that.
Or we could set the CMake flag to disable ffmpeg support, but it probably is needed

---
GitHub: https://github.com/NixOS/nixpkgs/issues/554358
