From: "matthiasbeyer" <matthiasbeyer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: truecrypt "invalid characters encountered"
Date: Mon, 02 May 2016 20:08:12 +0000
Message-ID: <15172@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/15172
X-GitHub-Login: matthiasbeyer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

Truecrypt fails to mount devices with the error message "invalid character encountered". The issue is [known](https://bugs.archlinux.org/task/47325) and a fix is [downgrading](https://wiki.archlinux.org/index.php/TrueCrypt).

From the latter link:

> Note: truecrypt 1:7.1a-3 and veracryptAUR 1.16-5 cannot mount volumes since the C++ ABI change on 2015-12-10, see FS#47325 and the forum thread. Downgrading to truecrypt 1:7.1a-2 works around the problem.
### Steps to reproduce

Try to mount an encrypted device with truecrypt from latest unstable.
## Technical details
- System: 16.09.git.9510670 (Flounder)
- Nix version: nix-env (Nix) 1.11.2
- Nixpkgs version: "16.09pre82105.7465bcd"

---
GitHub: https://github.com/NixOS/nixpkgs/issues/15172
