From: "xeji" <xeji@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Zero Test Failures (ZTF) for NixOS 18.09
Date: Mon, 07 May 2018 21:52:14 +0000
Message-ID: <40145@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/40145
X-GitHub-Login: xeji
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

While failures of channel-blocking NixOS tests tend to be fixed quickly, we generally seem to give less attention to non-blocking test failures. A number of these have been around for quite some time.

But tests are there for a reason, so I propose we adopt a slightly stricter approach to NixOS tests for 18.09:

- All tests in `nixos/tests` should either be dropped or become blockers for the full release channel and automatically be included in the `tested` Hydra job.
- Exceptions include tests of unstable/experimental features or tests under development. These could be tagged with an attribute like `meta.experimental = true;` to exclude them from the `tested`  job.

Some benefits of this approach:
- Leverages all existing tests  for QA as we will have to act upon each failure (at the very least, disable the test temporarily)
- Gives us an incentive to fix or get rid of unstable, randomly failing test cases
- Helps us clarify what is expected to work on partially supported platforms like i686 (which has a number of failing tests but not much seems to be done about it).

Implementing this will involve some tedious cleanup work but I believe this is worth it.

/cc @vcunat  @srhb @matthewbauer

---
GitHub: https://github.com/NixOS/nixpkgs/issues/40145
