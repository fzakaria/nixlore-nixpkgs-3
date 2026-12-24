From: "x80486" <x80486@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Manage Flatpak Repository Declaratively
Date: Thu, 24 Dec 2026 22:00:04 +0000
Message-ID: <607060@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/607060
X-GitHub-Login: x80486
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Currently, when enabling Flatpak support, it's not possible to manage the repositories within the same configuration block.

Would it be possible to enhance the Flatpak module/support to be able to manage the repositories as well?

Something around these lines might work (taken from `nix-flatpak`):

```nix
services = {
  flatpak = {
    enable = true;
    remotes = [
      {
        location = "https://dl.flathub.org/repo/flathub.flatpakrepo";
        name = "flathub";
      }
    ];
  };
};
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/607060
