From: "ralsei" <ralsei@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: fritzing, cura: No GSettings schemas upon file picker dialog
Date: Sun, 16 Apr 2017 02:08:28 +0000
Message-ID: <24943@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/24943
X-GitHub-Login: ralsei
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

Both Fritzing and Cura fail to open/save files with the same error (which are likely closely related):

```
(Fritzing:4503): GLib-GIO-ERROR **: No GSettings schemas are installed on the system
(python3:5202): GLib-GIO-ERROR **: No GSettings schemas are installed on the system
```

They both end in a trace trap and crash. The second one may be more related to Python than Cura. This also only happened after I switched from xmonad to XFCE.

Likely closely related to #24880 and #21647.

### Steps to reproduce

Fritzing:
- `nix-env -i fritzing`
- Run Fritzing
- Attempt to save the current project
- Examine trace trap

Cura:
- `nix-env -i cura`
- Run Cura
- Attempt to open the file picker and select an STL
- Examine trace trap

## Technical details

* System: NixOS 17.09pre102441.45344fd (Hummingbird)
* Nix version: 1.11.7
* Nixpkgs version: 17.09pre102441.45344fd

---
GitHub: https://github.com/NixOS/nixpkgs/issues/24943
