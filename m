From: "srhb" <srhb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Revisit how vm-tools load modules
Date: Fri, 04 May 2018 09:48:07 +0000
Message-ID: <39967@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/39967
X-GitHub-Login: srhb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description
Cleanup the fallout from #39946 in #39953

While this *works*, relying on insmod in this way appears to be broken, in that modules with the same alias do not appear to be handled in the same way as modprobe does. In this case, we ended up insmodding crc33c-intel which should not have happened.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/39967
