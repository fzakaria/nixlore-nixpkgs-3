From: "peterhoeg" <peterhoeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Ruby gems pull in gcc as runtime dependency
Date: Tue, 15 Aug 2017 06:55:26 +0000
Message-ID: <28283@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/28283
X-GitHub-Login: peterhoeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

Some ruby gems have a compiled component which requires gcc and libffi, but they will retain a *runtime* dependency on gcc as well.

I am not sure if this is a nixpkgs or bundix issue.

Cc: @manveru @cstrahan

### Steps to reproduce

1. Deploy ```sensu-client```  with nixops to any host
2. Notice the presence of gcc

## Technical details

* NixOS: 17.09.git.d7adff9938M (Hummingbird)
* Nix: nix-env (Nix) 1.11.13
* nixpkgs: 17.09.git.ffc06685a4M
* Sandboxing enabled:  true

---
GitHub: https://github.com/NixOS/nixpkgs/issues/28283
