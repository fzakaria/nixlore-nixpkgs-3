From: "garbas" <garbas@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] weechat: extending expression with extraBuildInputs
Date: Sat, 28 Feb 2015 01:45:34 +0000
Message-ID: <6597@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/6597
X-GitHub-Login: garbas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

make it easily possible to extend current buildInputs using override function.
eg.:

```
  weechat.override { extraBuildInputs = [ pythonPackages.pync ]; }
```

i've removed pync since its plugin dependency which can now be added via
extraBuildInputs.

@the-kenny @lovek323

---
GitHub: https://github.com/NixOS/nixpkgs/pull/6597
base-commit: f54a63ed32c9f84a00102f718f5dae11ef2e5d74
