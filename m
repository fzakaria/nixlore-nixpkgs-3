From: "nbp" <nbp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Missing "display-manager" job when enabling sddm
Date: Fri, 12 May 2017 12:30:03 +0000
Message-ID: <25735@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/25735
X-GitHub-Login: nbp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Enabling sddm display manager does not assert that the xserver is also enabled. Instead it raises an error message about the lack of the "display-manager" attribute of systemd.

```nix
{
  services.xserver.displayManager.sddm.enable = true;
}
```

We should probably add these assertions in all display managers, and desktop managers.

## Technical details

* System: NixOS: 17.03.11234a7a03913d

---
GitHub: https://github.com/NixOS/nixpkgs/issues/25735
