From: "globin" <globin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] nixborg: reference implementation for upcoming RFC on hydra PR testing
Date: Sat, 04 Nov 2017 17:08:53 +0000
Message-ID: <31255@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/31255
X-GitHub-Login: globin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

@nixborg consists of three seperate services:
 - nixborg: flask app to receive github hooks and fill a queue (currently redis, probably switching to rabbitmq in the future
- nixborg-workers: workers consuming the queue, doing the git handling, commenting on github, HTTP requesting to nixbot-receiver
- nixbot-receiver: stdlib-dependency-only python script to be run on hydra that calls out to hydra-update-jobset (PR for that cmdline utility upcoming on the hydra repository)

Code at: https://github.com/mayflower/nixborg (to be moved to the NixOS org if implementation is accepted)
PRs to see output: https://github.com/NixOS/nixpkgs/pull/30767, https://github.com/NixOS/nixpkgs/pull/30546
Hydra PR: https://github.com/NixOS/hydra/pull/516
RFC upcoming

cc @edolstra, @grahamc, @fpletz, @7c6f434c, @LnL7, @dezgeg

---
GitHub: https://github.com/NixOS/nixpkgs/pull/31255
base-commit: a9f13a4614da12a9582cc355dab966269a3e5847
