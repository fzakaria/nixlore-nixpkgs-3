From: "davidak" <davidak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: xdg-icon-resource install: cannot touch '/homeless-shelter/.local/share/icons/hicolor/.xdg-icon-resource-dummy'
Date: Sun, 02 Jun 2019 11:33:28 +0000
Message-ID: <62495@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/62495
X-GitHub-Login: davidak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm packaging phoronix-test-suite.

I get this error in the install process:

```
mkdir: cannot create directory '/homeless-shelter': Permission denied
mkdir: cannot create directory '/homeless-shelter': Permission denied
touch: cannot touch '/homeless-shelter/.local/share/icons/hicolor/.xdg-icon-resource-dummy': No such file or directory
```

It's probably caused by this command: `xdg-icon-resource install --context mimetypes --size 64 pts-core/static/images/openbenchmarking.png application-x-openbenchmarking`

https://github.com/phoronix-test-suite/phoronix-test-suite/blob/8ef44f39baf65e7473ce4670189ff64cd09113e9/install-sh#L106

Any idea why `/homeless-shelter` is used here?

Do i have to do something like this to fix the error? https://github.com/NixOS/nixpkgs/blob/32767d139f28fd3c00d687c04ec406258f7341e7/pkgs/applications/version-management/smartgithg/install_freedesktop_items.sh#L7

---
GitHub: https://github.com/NixOS/nixpkgs/issues/62495
