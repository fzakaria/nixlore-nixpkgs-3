From: "wizeman" <wizeman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: GPU hang with Intel graphics card and Chromium
Date: Tue, 09 Dec 2014 17:21:56 +0000
Message-ID: <5272.c66320662@nixpkgs.nixlore.dev>
In-Reply-To: <5272@nixpkgs.nixlore.dev>
References: <5272@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/5272#issuecomment-66320662
X-GitHub-Login: wizeman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

chrome://gpu says the following:

```
Graphics Feature Status
Canvas: Hardware accelerated
Flash: Hardware accelerated
Flash Stage3D: Hardware accelerated
Flash Stage3D Baseline profile: Hardware accelerated
Compositing: Hardware accelerated
Multiple Raster Threads: Disabled
Rasterization: Hardware accelerated
Threaded Rasterization: Enabled
Video Decode: Hardware accelerated
Video Encode: Hardware accelerated
WebGL: Hardware accelerated
Driver Bug Workarounds
clear_uniforms_before_first_program_use
count_all_in_varyings_packing
disable_post_sub_buffers_for_onscreen_surfaces
scalarize_vec_and_mat_constructor_args
Problems Detected
Clear uniforms before first program use on all platforms: 124764, 349137
Applied Workarounds: clear_uniforms_before_first_program_use
Mesa drivers in Linux handle varyings without static use incorrectly: 333885
Applied Workarounds: count_all_in_varyings_packing
Disable partial swaps on linux drivers: 339493
Applied Workarounds: disable_post_sub_buffers_for_onscreen_surfaces
Always rewrite vec/mat constructors to be consistent: 398694
Applied Workarounds: scalarize_vec_and_mat_constructor_args
Raster is using a single thread.
Disabled Features: multiple_raster_threads
Version Information
Data exported   12/9/2014, 6:19:37 PM
Chrome version  Chrome/39.0.2171.71
Operating system    Linux 3.17.6
Software rendering list version 0
Driver bug list version 7.7
ANGLE commit id unknown hash
2D graphics backend Skia
Command Line Args   --ppapi-flash-path=/nix/store/ln5sj7v6ynxf1vs50y707jj3bh21rbif-chromium-binary-plugins-flash/lib/libpepflashplayer.so --ppapi-flash-version=15.0.0.239 --flag-switches-begin --ignore-gpu-blacklist --flag-switches-end
Driver Information
Initialization time 237
Sandboxed   true
GPU0    VENDOR = 0x0000, DEVICE= 0x0000
Optimus false
AMD switchable  false
Driver vendor   Mesa
Driver version  10.2.9
Driver date 
Pixel shader version    1.30
Vertex shader version   1.30
Machine model name  
Machine model version   
GL_VENDOR   Intel Open Source Technology Center
GL_RENDERER Mesa DRI Intel(R) Sandybridge Mobile
GL_VERSION  3.0 Mesa 10.2.9
...
indow system binding vendor SGI
Window system binding version   1.4
Window system binding extensions    GLX_ARB_create_context GLX_ARB_create_context_profile GLX_ARB_create_context_robustness GLX_ARB_fbconfig_float GLX_ARB_framebuffer_sRGB GLX_ARB_multisample GLX_EXT_create_context_es2_profile GLX_EXT_framebuffer_sRGB GLX_EXT_import_context GLX_EXT_texture_from_pixmap GLX_EXT_visual_info GLX_EXT_visual_rating GLX_MESA_copy_sub_buffer GLX_OML_swap_method GLX_SGI_swap_control GLX_SGIS_multisample GLX_SGIX_fbconfig GLX_SGIX_pbuffer GLX_SGIX_visual_select_group GLX_INTEL_swap_event
Window manager  Xfwm4
Compositing manager No
Direct rendering    Yes
Reset notification strategy 0x8252
GPU process crash count 0
Log Messages
[3040:3040:1209/171937:ERROR:gpu_video_decode_accelerator.cc(301)] : Not implemented reached in void content::GpuVideoDecodeAccelerator::Initialize(media::VideoCodecProfile, IPC::Message*)HW video decode acceleration not available.
[3040:3040:1209/171937:ERROR:gpu_video_decode_accelerator.cc(301)] : Not implemented reached in void content::GpuVideoDecodeAccelerator::Initialize(media::VideoCodecProfile, IPC::Message*)HW video decode acceleration not available.
```

Disabling bumblebee didn't work, at least not with the 3.17.6 kernel.

I will file a bug in freedesktop.org. Thanks!
