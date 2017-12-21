From: "dtzWill" <dtzWill@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Automatically include all nixpkgs.tests in release jobsets?
Date: Thu, 21 Dec 2017 23:53:49 +0000
Message-ID: <32958@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/32958
X-GitHub-Login: dtzWill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Various functionality and integration tests have started to be added under the top-level attribute "tests",
and a selection of these have been included in the appropriate release jobset to ensure they pass before updating a channel.

Would it make sense to instead have all tests run for non-small jobsets (stable, unstable, etc.)?

Manually specifying them is unfortunate-- and even low-priority tests (like the one added in #32957) should be executed *somewhere* or their value is significantly diminished... arguably to the point where they might as well not exist at all :).

It'd be nice if more of these tests were included, but in order for that to happen we need a good place for them and an idea of what runs them when.

Related question (maybe inviting a bit of bike-shedding): should tests always live in /pkgs/tests, or only those that can't be put alongside one particular package?

---
GitHub: https://github.com/NixOS/nixpkgs/issues/32958
