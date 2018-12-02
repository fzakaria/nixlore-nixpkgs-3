From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] gnumake: disable subsecond mtime on darwin
Date: Sun, 02 Dec 2018 20:21:17 +0000
Message-ID: <51408@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/51408
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

gnumake can support subsecond mtimes if it is available. But Darwin
doesn’t support setting subsecond mtimes until 10.13! So we can just
disable this check to avoid the issue where most of our built tools
use seconds but make uses nanoseconds. Might fix some parallel issues
along the way.

Fixes #51221

/cc @endgame @delroth @thoughtpolice

---
GitHub: https://github.com/NixOS/nixpkgs/pull/51408
base-commit: 4112aec98c04efbc0773ad04dfac84683121c9ec
