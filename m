From: "unparalloser" <unparalloser@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Krita 4.0.0 doesn't start
Date: Sun, 25 Mar 2018 15:37:41 +0000
Message-ID: <37771@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/37771
X-GitHub-Login: unparalloser
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi!

## Issue description

The last Krita release (4.0.0) doesn't start, says this instead:
```
Setting XDG_DATA_DIRS "/nix/store/rv3vnz96sh9bcqvl185wd80yavjvdgzj-krita-4.0.0/bin/../share:/run/opengl-driver/share:/run/opengl-driver-32/share:/etc/profiles/per-user/tanyanevskaya/share:/home/tanyanevskaya/.nix-profile/share:/nix/var/nix/profiles/default/share:/run/current-system/sw/share"
Override language: ""
'g_io_module_load': /nix/store/h1n01p2wlaxn7iq0jg9lldjl9g05mwpi-glib-networking-2.56.0/lib/gio/modules/libgiognomeproxy.so: undefined symbol: g_io_module_load
Failed to load module: /nix/store/h1n01p2wlaxn7iq0jg9lldjl9g05mwpi-glib-networking-2.56.0/lib/gio/modules/libgiognomeproxy.so
'g_io_module_load': /nix/store/h1n01p2wlaxn7iq0jg9lldjl9g05mwpi-glib-networking-2.56.0/lib/gio/modules/libgiognutls.so: undefined symbol: g_io_module_load
Failed to load module: /nix/store/h1n01p2wlaxn7iq0jg9lldjl9g05mwpi-glib-networking-2.56.0/lib/gio/modules/libgiognutls.so
'g_io_module_load': /nix/store/h1n01p2wlaxn7iq0jg9lldjl9g05mwpi-glib-networking-2.56.0/lib/gio/modules/libgiolibproxy.so: undefined symbol: g_io_module_load
Failed to load module: /nix/store/h1n01p2wlaxn7iq0jg9lldjl9g05mwpi-glib-networking-2.56.0/lib/gio/modules/libgiolibproxy.so
OpenGL Info 
  Vendor:  Intel Open Source Technology Center 
  Renderer:  "Mesa DRI Intel(R) Ivybridge Mobile " 
  Version:  "3.0 Mesa 17.3.6" 
  Shading language:  1.30 
  Requested format:  QSurfaceFormat(version 3.0, options QFlags<QSurfaceFormat::FormatOption>(DeprecatedFunctions), depthBufferSize 24, redBufferSize -1, greenBufferSize -1, blueBufferSize -1, alphaBufferSize -1, stencilBufferSize 8, samples -1, swapBehavior QSurfaceFormat::SwapBehavior(DoubleBuffer), swapInterval 0, colorSpace QSurfaceFormat::ColorSpace(DefaultColorSpace), profile  QSurfaceFormat::OpenGLContextProfile(CompatibilityProfile)) 
  Current format:    QSurfaceFormat(version 3.0, options QFlags<QSurfaceFormat::FormatOption>(DeprecatedFunctions), depthBufferSize 24, redBufferSize 8, greenBufferSize 8, blueBufferSize 8, alphaBufferSize 0, stencilBufferSize 8, samples -1, swapBehavior QSurfaceFormat::SwapBehavior(DoubleBuffer), swapInterval 0, colorSpace QSurfaceFormat::ColorSpace(DefaultColorSpace), profile  QSurfaceFormat::OpenGLContextProfile(NoProfile)) 
     Version: 3.0
     Supports deprecated functions true 
     is OpenGL ES: false 
krita has opengl true
Available translations QSet("ug", "hr", "uk", "hu", "zh_TW", "ia", "mk", "uz", "mr", "ms", "is", "el", "vi", "it", "af", "eo", "nb", "es", "et", "eu", "ne", "ro", "ja", "ar", "en_US", "nl", "ru", "nn", "fa", "wa", "fi", "be", "mai", "bg", "se", "fr", "oc", "sk", "sl", "fy", "br", "bs", "sq", "nds", "sv", "ga", "kk", "km", "ko", "ca", "uz@cyrillic", "ta", "xh", "gl", "tg", "pa", "th", "ast", "cs", "tr", "pl", "hne", "cy", "ca@valencia", "pt_BR", "he", "pt", "en_GB", "da", "hi", "zh_CN", "de", "lt", "lv")
Available domain translations QSet("ug", "hr", "uk", "hu", "zh_TW", "ia", "mk", "uz", "mr", "ms", "is", "el", "vi", "it", "af", "eo", "nb", "es", "et", "eu", "ne", "ro", "ja", "ar", "en_US", "nl", "ru", "nn", "fa", "wa", "fi", "be", "mai", "bg", "se", "fr", "oc", "sk", "sl", "fy", "br", "bs", "sq", "nds", "sv", "ga", "kk", "km", "ko", "ca", "uz@cyrillic", "ta", "xh", "gl", "tg", "pa", "th", "ast", "cs", "tr", "pl", "hne", "cy", "ca@valencia", "pt_BR", "he", "pt", "en_GB", "da", "hi", "zh_CN", "de", "lt", "lv")
Qt UI languages ("en-US") "en_US.UTF-8"
Segmentation fault
```
### Steps to reproduce

Start Krita.

## Technical details

 - system: `"x86_64-linux"`
 - host os: `Linux 4.14.29, NixOS, 18.09pre133679.e08c2638f2c (Jellyfish)`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.0`
 - channels(root): `"nixos-overlay, nixos, nixos-hardware"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos/nixpkgs`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/37771
