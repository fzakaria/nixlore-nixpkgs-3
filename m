From: "copumpkin" <copumpkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: systemd.services.<foo>.path and buildInput hooks?
Date: Mon, 06 Feb 2017 15:21:33 +0000
Message-ID: <22498@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/22498
X-GitHub-Login: copumpkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Today, it can be a bit jarring for people to add something like `pythonPackages.foo` to `systemd.services.<foo>.path`, expecting it to behave like `buildInputs` in a build. Perhaps it'd be nice to have a `systemd.services.<foo>.inputs` option that works like `buildInputs` and triggers hooks that would make packages with hooks that modify the environment work properly?

---
GitHub: https://github.com/NixOS/nixpkgs/issues/22498
