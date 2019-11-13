From: "colemickens" <colemickens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] firefox-wrapper: rename gdkWayland->forceWayland; always use libglvnd
Date: Wed, 13 Nov 2019 22:21:06 +0000
Message-ID: <73365@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/73365
X-GitHub-Login: colemickens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change
Without this change, when starting Firefox with WebRender enabled, the default standard out/err is filled with errors.

Further, this cleans up some old remnants of what looks like early Firefox Wayland support that is no longer needed. I'm not even sure `libglvnd` needs to be optional.

Note: I'm not sure if I need to do this differently, or make more changes, for backward compat purposes?

A somewhat clipped log when starting Firefox (with WebRender enabled) without my change:
```
Attempting load of libEGL.so
Crash Annotation GraphicsCriticalError: |[0][GFX1-]: Failed to load EGL library: FEATURE_FAILURE_EGL_LOAD_3 (t=0.226486) [GFX1-]: Failed to load EGL library: FEATURE_FAILURE_EGL_LOAD_3
Crash Annotation GraphicsCriticalError: |[0][GFX1-]: Failed to load EGL library: FEATURE_FAILURE_EGL_LOAD_3 (t=0.226486) |[1][GFX1-]: Failed to load EGL library: FEATURE_FAILURE_EGL_LOAD_3 (t=0.226627) [GFX1-]: Failed to load EGL library: FEATURE_FAILURE_EGL_LOAD_3
Crash Annotation GraphicsCriticalError: |[0][GFX1-]: Failed to load EGL library: FEATURE_FAILURE_EGL_LOAD_3 (t=0.226486) |[1][GFX1-]: Failed to load EGL library: FEATURE_FAILURE_EGL_LOAD_3 (t=0.226627) |[2][GFX1-]: Failed to load EGL library: FEATURE_FAILURE_EGL_LOAD_3 (t=0.577772) [GFX1-]: Failed to load EGL library: FEATURE_FAILURE_EGL_LOAD_3
Crash Annotation GraphicsCriticalError: |[0][GFX1-]: Failed to load EGL library: FEATURE_FAILURE_EGL_LOAD_3 (t=0.226486) |[1][GFX1-]: Failed to load EGL library: FEATURE_FAILURE_EGL_LOAD_3 (t=0.226627) |[2][GFX1-]: Failed to load EGL library: FEATURE_FAILURE_EGL_LOAD_3 (t=0.577772) |[3][GFX1-]: Failed to get shared GL context (t=0.577814) [GFX1-]: Failed to get shared GL context
Crash Annotation GraphicsCriticalError: |[0][GFX1-]: Failed to load EGL library: FEATURE_FAILURE_EGL_LOAD_3 (t=0.226486) |[1][GFX1-]: Failed to load EGL library: FEATURE_FAILURE_EGL_LOAD_3 (t=0.226627) |[2][GFX1-]: Failed to load EGL library: FEATURE_FAILURE_EGL_LOAD_3 (t=0.577772) |[3][GFX1-]: Failed to get shared GL context (t=0.577814) |[4][GFX1-]: Failed to load EGL library 3! (t=0.577919) [GFX1-]: Failed to load EGL library 3!
Crash Annotation GraphicsCriticalError: |[0][GFX1-]: Failed to load EGL library: FEATURE_FAILURE_EGL_LOAD_3 (t=0.226486) |[1][GFX1-]: Failed to load EGL library: FEATURE_FAILURE_EGL_LOAD_3 (t=0.226627) |[2][GFX1-]: Failed to load EGL library: FEATURE_FAILURE_EGL_LOAD_3 (t=0.577772) |[3][GFX1-]: Failed to get shared GL context (t=0.577814) |[4][GFX1-]: Failed to load EGL library 3! (t=0.577919) |[5][GFX1-]: Failed GL context creation for WebRender: 0 (t=0.577936) [GFX1-]: Failed GL context creation for WebRender: 0
Crash Annotation GraphicsCriticalError: |[0][GFX1-]: Failed to load EGL library: FEATURE_FAILURE_EGL_LOAD_3 (t=0.226486) |[1][GFX1-]: Failed to load EGL library: FEATURE_FAILURE_EGL_LOAD_3 (t=0.226627) |[2][GFX1-]: Failed to load EGL library: FEATURE_FAILURE_EGL_LOAD_3 (t=0.577772) |[3][GFX1-]: Failed to get shared GL context (t=0.577814) |[4][GFX1-]: Failed to load EGL library 3! (t=0.577919) |[5][GFX1-]: Failed GL context creation for WebRender: 0 (t=0.577936) |[6][GFX1-]: Failed to connect WebRenderBridgeChild. (t=0.578027) [GFX1-]: Failed to connect WebRenderBridgeChild.
Crash Annotation GraphicsCriticalError: |[0][GFX1-]: Failed to load EGL library: FEATURE_FAILURE_EGL_LOAD_3 (t=0.226486) |[1][GFX1-]: Failed to load EGL library: FEATURE_FAILURE_EGL_LOAD_3 (t=0.226627) |[2][GFX1-]: Failed to load EGL library: FEATURE_FAILURE_EGL_LOAD_3 (t=0.577772) |[3][GFX1-]: Failed to get shared GL context (t=0.577814) |[4][GFX1-]: Failed to load EGL library 3! (t=0.577919) |[5][GFX1-]: Failed GL context creation for WebRender: 0 (t=0.577936) |[6][GFX1-]: Failed to connect WebRenderBridgeChild. (t=0.578027) |[7][GFX1-]: Failed to load EGL library 3! (t=0.578314) [GFX1-]: Failed to load EGL library 3!
Crash Annotation GraphicsCriticalError: |[0][GFX1-]: Failed to load EGL library: FEATURE_FAILURE_EGL_LOAD_3 (t=0.226486) |[1][GFX1-]: Failed to load EGL library: FEATURE_FAILURE_EGL_LOAD_3 (t=0.226627) |[2][GFX1-]: Failed to load EGL library: FEATURE_FAILURE_EGL_LOAD_3 (t=0.577772) |[3][GFX1-]: Failed to get shared GL context (t=0.577814) |[4][GFX1-]: Failed to load EGL library 3! (t=0.577919) |[5][GFX1-]: Failed GL context creation for WebRender: 0 (t=0.577936) |[6][GFX1-]: Failed to connect WebRenderBridgeChild. (t=0.578027) |[7][GFX1-]: Failed to load EGL library 3! (t=0.578314) |[8][GFX1-]: [OPENGL] Failed to init compositor with reason: FEATURE_FAILURE_OPENGL_CREATE_CONTEXT (t=0.578345) [GFX1-]: [OPENGL] Failed to init compositor with reason: FEATURE_FAILURE_OPENGL_CREATE_CONTEXT

(firefox:15570): dbind-WARNING **: 14:11:12.546: AT-SPI: Error retrieving accessibility bus address: org.freedesktop.DBus.Error.ServiceUnknown: The name org.a11y.Bus was not provided by any .service files
Crash Annotation GraphicsCriticalError: |[0][GFX1-]: Failed to load EGL library: FEATURE_FAILURE_EGL_LOAD_3 (t=0.226486) |[1][GFX1-]: Failed to load EGL library: FEATURE_FAILURE_EGL_LOAD_3 (t=0.226627) |[2][GFX1-]: Failed to load EGL library: FEATURE_FAILURE_EGL_LOAD_3 (t=0.577772) |[3][GFX1-]: Failed to get shared GL context (t=0.577814) |[4][GFX1-]: Failed to load EGL library 3! (t=0.577919) |[5][GFX1-]: Failed GL context creation for WebRender: 0 (t=0.577936) |[6][GFX1-]: Failed to connect WebRenderBridgeChild. (t=0.578027) |[7][GFX1-]: Failed to load EGL library 3! (t=0.578314) |[8][GFX1-]: [OPENGL] Failed to init compositor with reason: FEATURE_FAILURE_OPENGL_CREATE_CONTEXT (t=0.578345) |[9][GFX1-]: Failed to load EGL library 3! (t=0.718512) [GFX1-]: Failed to load EGL library 3!
Crash Annotation GraphicsCriticalError: |[0][GFX1-]: Failed to load EGL library: FEATURE_FAILURE_EGL_LOAD_3 (t=0.226486) |[1][GFX1-]: Failed to load EGL library: FEATURE_FAILURE_EGL_LOAD_3 (t=0.226627) |[2][GFX1-]: Failed to load EGL library: FEATURE_FAILURE_EGL_LOAD_3 (t=0.577772) |[3][GFX1-]: Failed to get shared GL context (t=0.577814) |[4][GFX1-]: Failed to load EGL library 3! (t=0.577919) |[5][GFX1-]: Failed GL context creation for WebRender: 0 (t=0.577936) |[6][GFX1-]: Failed to connect WebRenderBridgeChild. (t=0.578027) |[7][GFX1-]: Failed to load EGL library 3! (t=0.578314) |[8][GFX1-]: [OPENGL] Failed to init compositor with reason: FEATURE_FAILURE_OPENGL_CREATE_CONTEXT (t=0.578345) |[9][GFX1-]: Failed to load EGL library 3! (t=0.718512) |[10][GFX1-]: [OPENGL] Failed to init compositor with reason: FEATURE_FAILURE_OPENGL_CREATE_CONTEXT (t=0.718559) [GFX1-]: [OPENGL] Failed to init compositor with reason: FEATURE_FAILURE_OPENGL_CREATE_CONTEXT
Crash Annotation GraphicsCriticalError: |[0][GFX1-]: Failed to load EGL library: FEATURE_FAILURE_EGL_LOAD_3 (t=0.226486) |[1][GFX1-]: Failed to load EGL library: FEATURE_FAILURE_EGL_LOAD_3 (t=0.226627) |[2][GFX1-]: Failed to load EGL library: FEATURE_FAILURE_EGL_LOAD_3 (t=0.577772) |[3][GFX1-]: Failed to get shared GL context (t=0.577814) |[4][GFX1-]: Failed to load EGL library 3! (t=0.577919) |[5][GFX1-]: Failed GL context creation for WebRender: 0 (t=0.577936) |[6][GFX1-]: Failed to connect WebRenderBridgeChild. (t=0.578027) |[7][GFX1-]: Failed to load EGL library 3! (t=0.578314) |[8][GFX1-]: [OPENGL] Failed to init compositor with reason: FEATURE_FAILURE_OPENGL_CREATE_CONTEXT (t=0.578345) |[9][GFX1-]: Failed to load EGL library 3! (t=0.718512) |[10][GFX1-]: [OPENGL] Failed to init compositor with reason: FEATURE_FAILURE_OPENGL_CREATE_CONTEXT (t=0.718559) |[11][GFX1-]: Failed to load EGL library 3! (t=1.32254) [GFX1-]: Failed to load EGL library 3!
Crash Annotation GraphicsCriticalError: |[0][GFX1-]: Failed to load EGL library: FEATURE_FAILURE_EGL_LOAD_3 (t=0.226486) |[1][GFX1-]: Failed to load EGL library: FEATURE_FAILURE_EGL_LOAD_3 (t=0.226627) |[2][GFX1-]: Failed to load EGL library: FEATURE_FAILURE_EGL_LOAD_3 (t=0.577772) |[3][GFX1-]: Failed to get shared GL context (t=0.577814) |[4][GFX1-]: Failed to load EGL library 3! (t=0.577919) |[5][GFX1-]: Failed GL context creation for WebRender: 0 (t=0.577936) |[6][GFX1-]: Failed to connect WebRenderBridgeChild. (t=0.578027) |[7][GFX1-]: Failed to load EGL library 3! (t=0.578314) |[8][GFX1-]: [OPENGL] Failed to init compositor with reason: FEATURE_FAILURE_OPENGL_CREATE_CONTEXT (t=0.578345) |[9][GFX1-]: Failed to load EGL library 3! (t=0.718512) |[10][GFX1-]: [OPENGL] Failed to init compositor with reason: FEATURE_FAILURE_OPENGL_CREATE_CONTEXT (t=0.718559) |[11][GFX1-]: Failed to load EGL library 3! (t=1.32254) |[12][GFX1-]: [OPENGL] Failed to init compositor with reason: FEATURE_FAILURE_OPENGL_CREATE_CONTEXT (t=1.32258) [GFX1-]: [OPENGL] Failed to init compositor with reason: FEATURE_FAILURE_OPENGL_CREATE_CONTEXT
JavaScript error: , line 0: uncaught exception: Object
JavaScript error: , line 0: uncaught exception: Object
JavaScript error: moz-extension://8a7dccdd-9a4d-4fda-a8bf-79a1c0e60b17/common/sidebar-connection.js, line 89: Error: Attempt to postMessage on disconnected port
JavaScript error: moz-extension://8a7dccdd-9a4d-4fda-a8bf-79a1c0e60b17/common/sidebar-connection.js, line 89: Error: Attempt to postMessage on disconnected port
JavaScript warning: https://open.scdn.co/static/vendor.38438abe.js, line 0: Successfully compiled asm.js code (total compilation time 1ms)
JavaScript error: resource://gre/modules/WebNavigationContent.js, line 271: NS_NOINTERFACE: Component returned failure code: 0x80004002 (NS_NOINTERFACE) [nsIWebProgress.DOMWindow]
Extension error: [Exception... "Component returned failure code: 0x80004005 (NS_ERROR_FAILURE) [nsIDOMWindowUtils.removeSheet]"  nsresult: "0x80004005 (NS_ERROR_FAILURE)"  location: "JS frame :: resource://gre/modules/ExtensionCommon.jsm :: runSafeSyncWithoutClone :: line 75"  data: no] undefined 75
[[Exception stack
runSafeSyncWithoutClone@resource://gre/modules/ExtensionCommon.jsm:75:12
cleanup/<@resource://gre/modules/ExtensionContent.jsm:413:36
Current stack
runSafeSyncWithoutClone@resource://gre/modules/ExtensionCommon.jsm:81:9
cleanup/<@resource://gre/modules/ExtensionContent.jsm:413:36
]]
Exiting due to channel error.
Crash Annotation GraphicsCriticalError: |[C0][GFX1-]: Receive IPC close with reason=AbnormalShutdown (t=9.81542) Exiting due to channel error.
Exiting due to channel error.
Exiting due to channel error.
Exiting due to channel error.
[Child 15820, Chrome_ChildThread] WARNING: pipe error: Broken pipe: file /build/firefox-70.0.1/ipc/chromium/src/chrome/common/ipc_channel_posix.cc, line 728
[clipped]
[Child 15820, Chrome_ChildThread] WARNING: pipe error (3): Connection reset by peer: file /build/firefox-70.0.1/ipc/chromium/src/chrome/common/ipc_channel_posix.cc, line 358
Exiting due to channel error.
Exiting due to channel error.
Crash Annotation GraphicsCriticalError: |[C0][GFX1-]: Receive IPC close with reason=AbnormalShutdown (t=13.6711) 
```
Note this one: `Crash Annotation GraphicsCriticalError: |[0][GFX1-]: Failed to load EGL library: FEATURE_FAILURE_EGL_LOAD_3 (t=0.226486) |[1][GFX1-]: Failed to load EGL library: FEATURE_FAILURE_EGL_LOAD_3 (t=0.226627) |[2][GFX1-]: Failed to load EGL library: FEATURE_FAILURE_EGL_LOAD_3 (t=0.577772) |[3][GFX1-]: Failed to get shared GL context (t=0.577814) |[4][GFX1-]: Failed to load EGL library 3! (t=0.577919) |[5][GFX1-]: Failed GL context creation for WebRender: 0 (t=0.577936) |[6][GFX1-]: Failed to connect WebRenderBridgeChild. (t=0.578027) |[7][GFX1-]: Failed to load EGL library 3! (t=0.578314)`.

Afterward, the complete, non-clipped log is:
```
Attempting load of libEGL.so

(firefox:16916): dbind-WARNING **: 14:13:40.153: AT-SPI: Error retrieving accessibility bus address: org.freedesktop.DBus.Error.ServiceUnknown: The name org.a11y.Bus was not provided by any .service files
1573683220602	addons.webextension.treestyletab@piro.sakura.ne.jp	WARN	Loading extension 'treestyletab@piro.sakura.ne.jp': Reading manifest: Error processing variable_color_icons: An unexpected property was found in the WebExtension manifest.
Crash Annotation GraphicsCriticalError: |[0][GFX1-]: We don't have EGLSurface to draw into. Called too early? (t=3.02578) [GFX1-]: We don't have EGLSurface to draw into. Called too early?
JavaScript error: , line 0: uncaught exception: Object
JavaScript error: , line 0: uncaught exception: Object
JavaScript error: , line 0: uncaught exception: Object
JavaScript error: , line 0: uncaught exception: Object
JavaScript error: moz-extension://8a7dccdd-9a4d-4fda-a8bf-79a1c0e60b17/common/sidebar-connection.js, line 89: Error: Attempt to postMessage on disconnected port
JavaScript warning: https://open.scdn.co/static/vendor.38438abe.js, line 0: Successfully compiled asm.js code (total compilation time 2ms)
JavaScript error: resource://gre/modules/WebNavigationContent.js, line 271: NS_NOINTERFACE: Component returned failure code: 0x80004002 (NS_NOINTERFACE) [nsIWebProgress.DOMWindow]
Extension error: [Exception... "Component returned failure code: 0x80004005 (NS_ERROR_FAILURE) [nsIDOMWindowUtils.removeSheet]"  nsresult: "0x80004005 (NS_ERROR_FAILURE)"  location: "JS frame :: resource://gre/modules/ExtensionCommon.jsm :: runSafeSyncWithoutClone :: line 75"  data: no] undefined 75
[[Exception stack
runSafeSyncWithoutClone@resource://gre/modules/ExtensionCommon.jsm:75:12
cleanup/<@resource://gre/modules/ExtensionContent.jsm:413:36
Current stack
runSafeSyncWithoutClone@resource://gre/modules/ExtensionCommon.jsm:81:9
cleanup/<@resource://gre/modules/ExtensionContent.jsm:413:36
]]
Exiting due to channel error.
[Child 17213, Chrome_ChildThread] WARNING: pipe error (3): Connection reset by peer: file /build/firefox-70.0.1/ipc/chromium/src/chrome/common/ipc_channel_posix.cc, line 358
Exiting due to channel error.
Exiting due to channel error.
Exiting due to channel error.
Exiting due to channel error.
Crash Annotation GraphicsCriticalError: |[C0][GFX1-]: Receive IPC close with reason=AbnormalShutdown (t=11.6343) [Child 17091, Chrome_ChildThread] WARNING: pipe error (44): Connection reset by peer: file /build/firefox-70.0.1/ipc/chromium/src/chrome/common/ipc_channel_posix.cc, line 358
[Child 17091, Chrome_ChildThread] WARNING: pipe error (54): Connection reset by peer: file /build/firefox-70.0.1/ipc/chromium/src/chrome/common/ipc_channel_posix.cc, line 358
[Child 17091, Chrome_ChildThread] WARNING: pipe error (3): Connection reset by peer: file /build/firefox-70.0.1/ipc/chromium/src/chrome/common/ipc_channel_posix.cc, line 358
Exiting due to channel error.
Exiting due to channel error.

```
More verification that this is doing something good is still a wip.

###### Things done

- [ ] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS linux)
- Built on platform(s)
   - [ ] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nix-review --run "nix-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [ ] Ensured that relevant documentation is up to date
- [ ] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

###### Notify maintainers

cc @

---
GitHub: https://github.com/NixOS/nixpkgs/pull/73365
base-commit: fc553c0bc5411478e2448a707f74369ae9351e96
