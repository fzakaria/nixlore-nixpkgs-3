From: "spencerjanssen" <spencerjanssen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] stage-1: fix typo that breaks resume
Date: Thu, 30 Jul 2015 21:33:27 +0000
Message-ID: <9056@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/9056
X-GitHub-Login: spencerjanssen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

$d should be $sd, this causes resume from hibernate to fail if
resumeDevice is not explicitly set in config.  Introduced in commit:
'stage-1: Shut up warnings about swap devices that don't exist yet'

Resume stopped working after a recent update, and this commit fixes it for me.  I tested this against current nixos-unstable, but I have not tested the change after rebasing on master.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/9056
base-commit: 942e74bec8ba8d3de286f16a68dd73f22b78ce00
