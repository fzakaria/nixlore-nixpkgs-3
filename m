From: "wucke13" <wucke13@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Xserver/awesome buggy video output when changing resolution of screen
Date: Tue, 17 Oct 2017 11:06:12 +0000
Message-ID: <30502@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/30502
X-GitHub-Login: wucke13
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description
When a screen is connected, everything is fine (no matter whether it is the first, second or third screen, it is auto detected and it runs flawlessly). But when I change the resolution of a (or multiple) screen, everything on the output goes mad (like windows are drawn multiple times and are not aligned with the screen borders and so on, have a look on the Screenshot):

![2017-10-17t12 41 21_1024x768](https://user-images.githubusercontent.com/20400405/31661099-ce8d61c6-b339-11e7-8a73-9ed9cf03d4b6.png)

There is an offset between where the mouse is displayed and where it actually does things too. I had this very thing occur to me this year in spring using arch linux, however, the issue resolved itself after a few weeks (for reference: https://github.com/awesomeWM/awesome/issues/1704 ). I think (but I cannot confirm) that this issue was resolved due to an update of `Xserver`, which kind of fits, as the actual version of X I'm using now on nixos is  `Release Date: 2017-03-15`, so just a few weeks **before**  the issue was resolved in Arch (which happens to use the most recent release of X).

I'am relatively sure that this is not an direct awesome issue, but appears on awesome because is relying on X features more heavily than most established desktop environments. I was using awesome 4.1 when this happened and after it was resolved on arch, now I have awesome 4.2, which implicates that the issue is not caused by awesome.

### Steps to reproduce
+ Connect a screen to a machine running nixos and awesome wm
+ Use `arandr` or `xrandr` to change the resoultion of at least one connected screen

## Technical details
* awesomewm: `awesome 4.2 (Human after all)`
* X: `X.Org X Server 1.19.3`
* System: NixOS: `17.09.1535.1fdca25ee8 (Hummingbird)`
* Nix version: `nix-env (Nix) 1.11.15`
* Nixpkgs version: "17.09.1535.1fdca25ee8"
* Sandboxing enabled: `build-use-sandbox = false`

Is there an easy way of trying different X releases?

---
GitHub: https://github.com/NixOS/nixpkgs/issues/30502
