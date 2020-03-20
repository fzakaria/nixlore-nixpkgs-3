From: "clojurians-org" <clojurians-org@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nixpkgs-built packages having issues running on fontconfig 2.13 distros
Date: Fri, 20 Mar 2020 07:38:56 +0000
Message-ID: <82983@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/82983
X-GitHub-Login: clojurians-org
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

chromium can't input chinese

### Steps to reproduce
```
[larluo@larluo ~]$ nix-env -f '<nixpkgs>' -iA chromium
installing 'chromium-80.0.3987.132'

[larluo@larluo ~]$ chromium
Gtk-Message: 15:33:46.428: Failed to load module "pk-gtk-module"
Gtk-Message: 15:33:46.428: Failed to load module "canberra-gtk-module"
Gtk-Message: 15:33:46.429: Failed to load module "pk-gtk-module"
Gtk-Message: 15:33:46.429: Failed to load module "canberra-gtk-module"
[11330:11330:0320/153346.481271:ERROR:gl_surface_glx.cc(89)] glXGetFBConfigs failed.
[11330:11330:0320/153346.481313:ERROR:gl_surface_glx.cc(129)] Failed to get GLXConfig
[11330:11330:0320/153346.481322:ERROR:gl_surface_glx.cc(478)] CreateDummyWindow(gfx::GetXDisplay()) failed
[11330:11330:0320/153346.481328:ERROR:gl_initializer_x11.cc(148)] GLSurfaceGLX::InitializeOneOff failed.
[11330:11330:0320/153346.482794:ERROR:viz_main_impl.cc(161)] Exiting GPU process due to errors during initialization
[11355:11355:0320/153346.528639:ERROR:gpu_channel_manager.cc(459)] ContextResult::kFatalFailure: Failed to create shared context for virtualization.
Fontconfig warning: "/etc/fonts/fonts.conf", line 5: unknown element "its:rules"
Fontconfig warning: "/etc/fonts/fonts.conf", line 6: unknown element "its:translateRule"
Fontconfig error: "/etc/fonts/fonts.conf", line 6: invalid attribute 'translate'
Fontconfig error: "/etc/fonts/fonts.conf", line 6: invalid attribute 'selector'
Fontconfig error: "/etc/fonts/fonts.conf", line 7: invalid attribute 'xmlns:its'
Fontconfig error: "/etc/fonts/fonts.conf", line 7: invalid attribute 'version'
Fontconfig warning: "/etc/fonts/fonts.conf", line 9: unknown element "description"
Fontconfig error: Cannot load config file from /etc/fonts/fonts.conf

```
## Technical details
```
[larluo@larluo ~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 4.18.0-147.el8.x86_64, CentOS Linux, 8 (Core)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3.3`
 - channels(larluo): `"home-manager, nixpkgs-20.03beta591.99a3d7a86fc"`
 - nixpkgs: `/home/larluo/.nix-defexpr/channels/nixpkgs`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/82983
