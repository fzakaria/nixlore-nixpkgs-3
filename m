From: "lprndn" <lprndn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Setting videoDrivers to radeon doesn't fetch xf86-video-ati
Date: Tue, 27 Mar 2018 15:15:47 +0000
Message-ID: <37917@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/37917
X-GitHub-Login: lprndn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description
Since 2 months or so, couldn't get my amd GPU working.
Today I switched from:
`services.xserver.videoDrivers = ["radeon"]`
to:
`services.xserver.videoDrivers = ["ati"]`
which actually fetched xf86-video-ati and it's now working.
I suppose it was the missing piece.

I don't know if it's an expected behavior but it seems to have changed during the past few months.

### Steps to reproduce
Set in configuration.nix:
`services.xserver.videoDrivers = ["radeon"];`

## Technical details
 - system: `"x86_64-linux"`
 - host os: `Linux 4.15.12, NixOS, 18.03pre131587.b6ddb9913f2 (Impala)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.0`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/37917
