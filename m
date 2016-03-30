From: "Profpatsch" <Profpatsch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] mkRemovedOptionModule: add replacement argument
Date: Wed, 30 Mar 2016 00:39:03 +0000
Message-ID: <14311@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/14311
X-GitHub-Login: Profpatsch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

When displaying a warning about a removed Option we should always
include reasoning why it was removed and how to get the same
functionality without it.

Introduces such a description argument and patches occurences (mostly
with an empty string).

Tested manually by trying the cases: empty string replacement message, nonempty string replacement message, with the `startGnuPGAgent` option.

cc @peti, I’ve copied your commit description for the gpg-agent and added a few changes (second commit).

Example:
![screenshot](https://cloud.githubusercontent.com/assets/3153638/14128415/1292a46c-f621-11e5-8caa-08e3811733ee.png)

---
GitHub: https://github.com/NixOS/nixpkgs/pull/14311
base-commit: 15072e8986c7cae755e9793ccdd786132f869678
