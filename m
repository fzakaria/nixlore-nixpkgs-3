From: "Profpatsch" <Profpatsch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: beets: Include patch or change replaygain backend
Date: Tue, 13 Oct 2015 14:32:27 +0000
Message-ID: <10376@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/10376
X-GitHub-Login: Profpatsch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

In the current version, the replaygain backend used by nixpkgs has a bug that crashes beets.

A fix is available [here](https://github.com/sampsyo/beets/commit/225ba282cdcf57b62a4659857f16e319118c961d) and needs to be cherry-picked.
Bear in mind that this patch doesn’t handle the error, it only skips the files where it happens.

Alternatively it might make sense to switch to a different backend, there are others available, documented in https://beets.readthedocs.org/en/latest/plugins/replaygain.html 

cc @aszlig @pjones @domenkozar

---
GitHub: https://github.com/NixOS/nixpkgs/issues/10376
