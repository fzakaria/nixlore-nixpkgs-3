From: "layus" <layus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] Firefox: do not crash on print dialog.
Date: Mon, 09 Oct 2017 08:04:13 +0000
Message-ID: <30242@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/30242
X-GitHub-Login: layus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Firefox sometimes crashes when requested to print a page.
The issue is that related gsettings are not found.

I know this should be handled by the gnome3 desktop-manager environment, but for some reason it is not.
Considering how fragile that method is, and that all the similar packages are already wrapped,
I think we should also wrap firefox.
It's a pretty trivial change as it only affects the wrapper.

/cc @vcunat for this ehances 700d6186a30

---
GitHub: https://github.com/NixOS/nixpkgs/pull/30242
base-commit: 88c16a63c6e4355f1e7f78e1727f19a1c8eabee0
