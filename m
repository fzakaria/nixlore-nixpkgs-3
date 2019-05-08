From: "offlinehacker" <offlinehacker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: kubernetes: bootstrap process is hacked-up together and broken
Date: Wed, 08 May 2019 10:32:33 +0000
Message-ID: <61135@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/61135
X-GitHub-Login: offlinehacker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

I thought that we finally were at the point where whole kubernetes nixos module could be said to be stable, but idk why whole bootstrap process had to be so messed up. Sometimes things are supposed to be stateless, and introducing state only presents more problems. Systemd has tools that you can represent dependencies, but `ConditionPathExists` was not designed for this, but purely for disablng/enabling units based on paths. I can say i'm sad (panda), that i would probably replace my k8s tests with something else, as it's not only technical issue, but also the fact, that these changes can be merged into master so easily without even running any tests.

@srhb @johanot @calbrecht 

### Steps to reproduce

Just run tests and check how it fails.

## Technical details

All custom magic scripts in kubernetes that do `until X; bad-check; done` and all `ConditionPathExists` attempts, and all unnecessary additional targets, that make me a sad panda.

### How to improve

Remove all magic scripts and leave statelessness to do its magic.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/61135
