From: "jacereda" <jacereda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: fixDarwinDylibNames fails for some libraries
Date: Sat, 20 Apr 2019 12:35:17 +0000
Message-ID: <59925@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/59925
X-GitHub-Login: jacereda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description
While trying to fix the samba build for Darwin I found that it installs some libraries without write permissions. `fixDarwinDylibNames` won't help for those.

Could it do a `chmod u+w` prior to `install_name_tool`?

---
GitHub: https://github.com/NixOS/nixpkgs/issues/59925
