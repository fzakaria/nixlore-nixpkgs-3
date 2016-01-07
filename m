From: "edolstra" <edolstra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Nixpkgs/NixOS jobset bloat
Date: Thu, 07 Jan 2016 11:01:09 +0000
Message-ID: <12203@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/12203
X-GitHub-Login: edolstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The Nixpkgs/NixOS jobsets are getting really huge. For example:
- nixos:release-14.12: 26922 jobs
- nixos:release-15.09: 48693 jobs
- nixos:trunk-combined: 69766 jobs
- nixpkgs:trunk: 91297 jobs

Due to this, Nixpkgs evaluation is timing out (e.g. the staging jobset cannot be evaluated anymore: http://hydra.nixos.org/jobset/nixpkgs/staging#tabs-errors). Also, it delays channel updates - e.g. the nixos:trunk-combined channel cannot be updated until ~70K packages have been built.

It would be good to know where this growth is coming from, and do some trimming if appropriate.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/12203
