From: "michalrus" <michalrus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: imgurbash no longer works (and seems unlikely to get fixed?)
Date: Mon, 04 Apr 2016 15:18:45 +0000
Message-ID: <14444@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/14444
X-GitHub-Login: michalrus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

The Imgur API has changed.

See the discussion in https://aur.archlinux.org/packages/imgurbash/ .
### Steps to reproduce

```
% nix-shell -p scrot imgurbash --run 't=$(mktemp) ; scrot $t.png ; imgurbash $t.png'

Delete page:
% curl -Ssf http://imgur.com/api/upload.xml
curl: (22) The requested URL returned error: 404 Not Found
%
```
## Technical details
- System: NixOS 16.09pre79453.32b7b00 (Flounder)
- Nix version: nix-env (Nix) 1.11.2
- Nixpkgs version: "16.09pre79453.32b7b00"

---
GitHub: https://github.com/NixOS/nixpkgs/issues/14444
