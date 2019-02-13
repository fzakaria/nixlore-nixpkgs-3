From: "davidak" <davidak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Programs assume files from nix store writable
Date: Wed, 13 Feb 2019 06:10:41 +0000
Message-ID: <55683@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/55683
X-GitHub-Login: davidak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

Some programs have issues on NixOS because files copied from nix store are read only.

This results in permission errors like this:

`PermissionError: [Errno 13] Permission denied: '/home/davidak/.openshot_qt/title/temp.svg' `


Is there any way to solve it for us or do we rely on upstream to fix it? What can we suggest them as a better way doing it?

I had this multiple times: https://github.com/NixOS/nixpkgs/issues/32898 https://github.com/NixOS/nixpkgs/issues/43685

Some developers refuse to fix such errors: "Both 1970 dates and invalid permissions are caused by NixOS being crazy, not Nikola."

---
GitHub: https://github.com/NixOS/nixpkgs/issues/55683
