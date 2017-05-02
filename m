From: "ToxicFrog" <ToxicFrog@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: rspamd has no extraConfig and no way to configure workers
Date: Tue, 02 May 2017 12:40:18 +0000
Message-ID: <25437@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/25437
X-GitHub-Login: ToxicFrog
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description
In particular, there's no way to set the worker count; on startup rspamd will start as many workers as you have cores, each one consuming a hefty chunk of memory. But this is also a problem for people who want to e.g. increase worker timeouts or use rspamd on non-MIME traffic.


### Steps to reproduce
- set `services.rmilter.enable = false` and `services.rspamd.enable = true`
- Activate
- Look at all those rspamd workers! So many of them!


## Technical details

* System: 17.09pre106230.e89343dc08 (Hummingbird)
* Nix version: nix-env (Nix) 1.11.9
* Nixpkgs version: 17.09pre106299.7f3b857d0d

---
GitHub: https://github.com/NixOS/nixpkgs/issues/25437
