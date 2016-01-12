From: "abbradar" <abbradar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] swap service: don't restart mkswap.service on switches
Date: Tue, 12 Jan 2016 15:03:21 +0000
Message-ID: <12336@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/12336
X-GitHub-Login: abbradar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Sadly, we can't instruct systemd to properly restart device-name.swap when this service restarts (or I haven't found the way to do so). As of now blindly restarting it would only get you a bunch of errors about device already used -- let's avoid it.

EDIT: a bunch of errors would only be visible if you have an encrypted swap, otherwise it'll start properly, but only because we haven't implemented changing sizes of existing swap files yet ~_^.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/12336
base-commit: d5c070283b4add1a38822177be9f39cf94082aa7
