From: "aszlig" <aszlig@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/9] Add video recording to NixOS VM tests
Date: Mon, 28 May 2018 07:07:36 +0000
Message-ID: <41165@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41165
X-GitHub-Login: aszlig
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Sometimes, it's a bit difficult to debug VM tests post-mortem, especially when GUIs are involved. So this adds a new `nixos-test` QEMU UI module to `qemu_test`, which writes raw video frame deltas to an intermediate file (the reasons for this are detailed in the commit message of db8e70f8636440f2c685461e20fc981170301981), so that it can be encoded to a video file at a later stage.

Encoding of the video is done using a helper tool called `nixos-test-encode-video`, which encodes the intermediate format into a more commonly recognized one determined by the filename given (for example `nixos-test-encode-video foo.video bar.webm` will encode the intermediate `foo.video` into `bar.webm` using a WebM container with VP9).

NixOS VM test runners now have another attribute called `videos`, which will gather all the build products from the normal test runner, encode the videos to WebM and add them to the build products. This could see a bit of improvement in Hydra so that those videos are directly displayed in the browser instead of a download.

I've also added usage of the `.video` attribute in `release.nix`, so that this is done by default but doesn't increase test run time when building the tests directly without going through `release.nix`.

A Hydra jobset of this branch is available at https://headcounter.org/hydra/jobset/aszlig/nixos-tests.

Partial example GIF from the [enlightenment test](https://github.com/NixOS/nixpkgs/blob/d05a57e8ff427e4d728f31925e3c6f6b2dba41fc/nixos/tests/enlightenment.nix):

![0vd1c18y8jw1a460ynwdfyhx1gyv4zha-test](https://user-images.githubusercontent.com/192147/91628041-53f65f00-e9bc-11ea-87e3-d074587e36cd.gif)

Converted back to draft since there are still a few issues to solve:

  * [ ] Add version field for intermediate format
  * [ ] Test whether endian conversion is done correctly
  * [ ] Move encoder and QEMU driver into separate repository
  * [ ] Improve frame timing/pixel format options in encoder

---
GitHub: https://github.com/NixOS/nixpkgs/pull/41165
base-commit: dee5129a1f6365370014efd4523b97124493c6d1
