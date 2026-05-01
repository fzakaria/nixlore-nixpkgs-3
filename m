From: "qweered" <qweered@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: system-config-printer needs pysmb to add Windows network printer
Date: Fri, 01 May 2026 01:56:03 +0000
Message-ID: <11716.c4357366792@nixpkgs.nixlore.dev>
In-Reply-To: <11716@nixpkgs.nixlore.dev>
References: <11716@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/11716#issuecomment-4357366792
X-GitHub-Login: qweered
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Resolved. `pkgs/tools/misc/system-config-printer/default.nix:101-110` now includes `pysmbc` in `pythonPath` (system-config-printer's `newprinter.py` does `import smbc as pysmb`), so the original `NameError` no longer occurs. Closing.
