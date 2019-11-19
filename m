From: "srhb" <srhb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: services.nginx.preStart has bad UX
Date: Tue, 19 Nov 2019 06:48:55 +0000
Message-ID: <73742@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/73742
X-GitHub-Login: srhb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
The option `services.nginx.preStart` contains bootstrap code necessary for the first run on nginx to succeed, but it's defined with option default priority, so setting the option without manually prepending the option default or using priority 1500 breaks the first startup.

It should probably be created with normal config priority instead.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/73742
