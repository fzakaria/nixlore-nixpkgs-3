From: "aoqia194" <aoqia194@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: vivaldi: gpu process crashing on startup with amdgpu
Date: Mon, 21 Dec 2026 23:48:27 +0000
Message-ID: <605771@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/605771
X-GitHub-Login: aoqia194
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261221234827.ICCNLI-qrn-mmRB-z9O2N5hi9KEoG4RkHBF1TkrwtzA@z>

### Nixpkgs version

- Stable (26.11)

### Describe the bug

Using the `vivaldi` package after upgrading to 26.11 results in the browser GPU process crashing when vivaldi is launched from KDE's application launcher (or any other source). This results in hardware acceleration being completely disabled and fallback to software rendering.

This problem could also be potentially an issue with upstream chromium or similar, though I am not sure if that is the case or not.

*To be clear*, the hardware acceleration works as expected when running vivaldi from the terminal.

### Steps to reproduce

1. Install `vivaldi` package using any method
2. Open vivaldi using any method other than the terminal - I am using KDE's application launcher
3. Navigate to `vivaldi://gpu` and observe all of the hardware information being either **Disabled** or software rendering only[1]
4. Scroll to the bottom and observe similar logs[2]

[1] - GPU features:
```
Graphics Feature Status
=======================
*   Canvas: Software only. Hardware acceleration disabled
*   Direct Rendering Display Compositor: Disabled
*   Compositing: Software only. Hardware acceleration disabled
*   Multiple Raster Threads: Disabled
*   OpenGL: Disabled
*   Rasterization: Software only. Hardware acceleration disabled
*   Raw Draw: Disabled
*   Skia Graphite: Disabled
*   TreesInViz: Disabled
*   Video Decode: Software only. Hardware acceleration disabled
*   Video Encode: Software only. Hardware acceleration disabled
*   Vulkan: Disabled
*   WebGL: Disabled
*   WebGPU: Disabled
*   WebGPU interop: Disabled
*   WebNN: Disabled
```

[2] - Logs:
```
Log Messages
============
GpuProcessHost: The GPU process exited normally. Everything is okay.
[100097:100097:1222/104837.786801:WARNING:chromium/ui/ozone/platform/wayland/ozone_platform_wayland.cc:331] : Failed to find drm render node path.
[100097:100097:1222/104837.786895:WARNING:chromium/ui/ozone/platform/wayland/gpu/wayland_buffer_manager_gpu.cc:456] : Failed to initialize drm render node handle.
[100097:100097:1222/104837.790154:ERROR:chromium/ui/gl/angle_platform_impl.cc:34] : Display.cpp:1505 (initialize): ANGLE Display::initialize error 12289: Failed to get system egl display
[100097:100097:1222/104837.790213:ERROR:chromium/ui/gl/egl_util.cc:92] : EGL Driver message (Critical) eglInitialize: Failed to get system egl display
[100097:100097:1222/104837.790239:ERROR:chromium/ui/gl/gl_display.cc:613] : eglInitialize OpenGL failed with error EGL_NOT_INITIALIZED, trying next display type
[100097:100097:1222/104837.790309:ERROR:chromium/ui/gl/angle_platform_impl.cc:34] : Display.cpp:1505 (initialize): ANGLE Display::initialize error 12289: Failed to get system egl display
[100097:100097:1222/104837.790336:ERROR:chromium/ui/gl/egl_util.cc:92] : EGL Driver message (Critical) eglInitialize: Failed to get system egl display
[100097:100097:1222/104837.790357:ERROR:chromium/ui/gl/gl_display.cc:613] : eglInitialize OpenGLES failed with error EGL_NOT_INITIALIZED
[100097:100097:1222/104837.790378:ERROR:chromium/ui/gl/gl_display.cc:648] : Initialization of all (2) EGL display types failed.
[100097:100097:1222/104837.790403:ERROR:chromium/ui/ozone/common/gl_ozone_egl.cc:26] : GLDisplayEGL::Initialize failed.
[100097:100097:1222/104837.790471:ERROR:chromium/ui/gl/angle_platform_impl.cc:34] : Display.cpp:1505 (initialize): ANGLE Display::initialize error 12289: Failed to get system egl display
[100097:100097:1222/104837.790499:ERROR:chromium/ui/gl/egl_util.cc:92] : EGL Driver message (Critical) eglInitialize: Failed to get system egl display
[100097:100097:1222/104837.790518:ERROR:chromium/ui/gl/gl_display.cc:613] : eglInitialize OpenGL failed with error EGL_NOT_INITIALIZED, trying next display type
[100097:100097:1222/104837.790562:ERROR:chromium/ui/gl/angle_platform_impl.cc:34] : Display.cpp:1505 (initialize): ANGLE Display::initialize error 12289: Failed to get system egl display
[100097:100097:1222/104837.790588:ERROR:chromium/ui/gl/egl_util.cc:92] : EGL Driver message (Critical) eglInitialize: Failed to get system egl display
[100097:100097:1222/104837.790607:ERROR:chromium/ui/gl/gl_display.cc:613] : eglInitialize OpenGLES failed with error EGL_NOT_INITIALIZED
[100097:100097:1222/104837.790627:ERROR:chromium/ui/gl/gl_display.cc:648] : Initialization of all (2) EGL display types failed.
[100097:100097:1222/104837.790649:ERROR:chromium/ui/ozone/common/gl_ozone_egl.cc:26] : GLDisplayEGL::Initialize failed.
[100097:100097:1222/104837.791503:ERROR:chromium/components/viz/service/main/viz_main_impl.cc:192] : Exiting GPU process due to errors during initialization
```

### Minimal reproducer

```nix

```

### Expected behaviour

Launching the browser from methods other than the terminal shouldn't crash the GPU process.

`vivaldi://gpu` should contain similar enabled GPU features:

```
Graphics Feature Status
=======================
*   Canvas: Hardware accelerated
*   Direct Rendering Display Compositor: Disabled
*   Compositing: Hardware accelerated
*   Multiple Raster Threads: Enabled
*   OpenGL: Enabled
*   Rasterization: Hardware accelerated on all pages
*   Raw Draw: Disabled
*   Skia Graphite: Disabled
*   TreesInViz: Disabled
*   Video Decode: Hardware accelerated
*   Video Encode: Software only. Hardware acceleration disabled
*   Vulkan: Disabled
*   WebGL: Hardware accelerated
*   WebGPU: Hardware accelerated
*   WebGPU interop: Hardware accelerated
*   WebNN: Disabled
```

`vivaldi://gpu` should contain similar log output (that lacks any GPU process crash errors):

```
Log Messages
============
[83810:83810:1222/101042.047547:ERROR:chromium/ui/ozone/platform/wayland/gpu/wayland_surface_factory.cc:249] : '--ozone-platform=wayland' is not compatible with Vulkan. Consider switching to '--ozone-platform=x11' or disabling Vulkan
[83810:83810:1222/101042.090839:WARNING:chromium/sandbox/policy/linux/sandbox_linux.cc:416] : InitializeSandbox() called with multiple threads in process gpu-process.
```

### Screenshots

_No response_

### Relevant log output

```console

```

### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 7.3.9, NixOS, 26.11 (Zokor), 26.11.20261215.1a16474`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.35.6`
 - channels(root): `"nixos-26.05, nixos-unstable"`
 - nixpkgs: `/nix/store/qibg7f1b28b08bib795qxwqvqfbjg50a-source`

### Notify maintainers

@marcusramberg @max06 @wineee @brw

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)


### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+label%3A%220.kind%3A+bug%22+-label%3A%226.topic%3A+darwin%22+-label%3A%226.topic%3A+nixos%22). 
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.
- [x] I assert that I have read the [automation/AI policy](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#automationai-policy) and that this issue report complies with it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/605771
