From: "copumpkin" <copumpkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] apache-kafka service: change default brokerId to -1
Date: Tue, 24 Jan 2017 17:33:39 +0000
Message-ID: <22103@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/22103
X-GitHub-Login: copumpkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

A default of 0 means that if you deploy two NixOS boxes with the default configuration, the second will fail because the brokerId was already in use. Using -1 instead tells it to pick one automatically at first start.

Fixes #22100 

cc @ragnard @shlevy

---
GitHub: https://github.com/NixOS/nixpkgs/pull/22103
base-commit: ca8ab806bb159b4e60f0adaf4a10abbad3b7ae77
