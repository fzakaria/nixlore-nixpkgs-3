From: "rbasso" <rbasso@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: firefox: Not respecting 'services.xserver.dpi' after moving to GTK3
Date: Wed, 19 Apr 2017 15:17:22 +0000
Message-ID: <25023@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/25023
X-GitHub-Login: rbasso
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

Firefox is not being affected by the `services.xserver.dpi` settings anymore.

I don't understand it well enough to identify the cause, but I **partially** bisected the problem and it seems to be cause by enabling GTK3 as default:

```diff
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -13714,7 +13714,7 @@ with pkgs;
   inherit (callPackages ../applications/networking/browsers/firefox {
     inherit (gnome2) libIDL;
     libpng = libpng_apng;
-    enableGTK3 = false;
+    enableGTK3 = true;
     python = python2;
     gnused = gnused_422;
   }) firefox-unwrapped firefox-esr-unwrapped;
```

- 2017-04-09 - commit dd25b6da62ca6bb6a28a87a39e3505cf6b6a933a - **OK**
- 2017-04-10 - commit 999cf98de9fadf368aa8eb160ecbc929e6e5499d  - Possible origin
- 2017-04-10 - commit 0e0e7c1a8f89279a154881d78ed67f05b7b50817 - **NOT OK**

### Steps to reproduce

- Close all open Firefox instances

- Run firefox in KDE having `services.xserver.dpi` set.
    ```
    nix-shell -p firefox --run firefox
    ```

- Check if Firefox correctly adjusted its resolution to match your DPI settings.

## Technical details

* System: `17.09.git.f0fac3b (Hummingbird)`
* Nix version: `nix-env (Nix) 1.11.8`
* Nixpkgs version: `"17.09.git.f0fac3b578"`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/25023
