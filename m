From: "coroa" <coroa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/3] vlc: fixing segfaults, by updating ffmpeg to 1.2.3 and vlc to 2.0.8a
Date: Sun, 15 Sep 2013 17:14:23 +0000
Message-ID: <972@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/972
X-GitHub-Login: coroa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

since the vlc 2.0.8 update i was unable to watch quite a lot of different videos as vlc segfaulted as soon as one launched the video. the update to 2.0.8a together with ffmpeg's version bump brings those videos back.

at the same time, i noticed that vlc kept missing the librsvg library. moving cairo in the librsvg expression into the propagatedBuildInputs fixes this as well. i suppose adding cairo to vlc's buildinputs would achieve the same. i'm unsure whether this is the correct fix.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/972
base-commit: 986b34580de5e5fe51b95077acbd6d4e8a0fb829
