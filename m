From: "Nekroze" <Nekroze@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Mono needs mprotect disabled when pax is enabled
Date: Tue, 17 Jan 2017 05:07:14 +0000
Message-ID: <21944@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/21944
X-GitHub-Login: Nekroze
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description
When `security.grsecurity.enable = true` mono has segfaults.

### Steps to reproduce
```
{
security.grsecurity.enable = true;
services.sonarr.enable = true;
}
```

Deploy/rebuild, sonarr works, then reboot to enable grsec/pax kernel and sonarr will not start.

## Technical details

* System: NixOS: `16.09pre-git (Flounder)`
* Nix version: `1.11.6`
* Nixpkgs version: `16.09pre-git`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/21944
