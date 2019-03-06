From: "amazari" <amazari@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] chromium: Add optional vaapi hw video decoding support
Date: Wed, 06 Mar 2019 10:41:26 +0000
Message-ID: <56794.c470058975@nixpkgs.nixlore.dev>
In-Reply-To: <56794@nixpkgs.nixlore.dev>
References: <56794@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/56794#issuecomment-470058975
X-GitHub-Login: amazari
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hey @colemickens.
> **Attempt 1** Naive:
> 
> ```shell
> [cole@xeep:~]$ unset LIBVA_DRIVER_NAME # it's not normally set
> [cole@xeep:~]$ GDK_BACKEND=x11 /nix/store/65n4m3rkn9q2bfcrmz2xpp61823v7cwm-chromium-72.0.3626.121/bin/chromium --log-level=9 --enable-logging=stderr --v=9 &> log.txt
> [cole@xeep:~]$ cat log.txt | grep libva
> libva error: va_getDriverName() failed with unknown libva error,driver_name=(null)
> ```
> **Attempt 1** Explicit: i965
> 
> ```shell
> [cole@xeep:~]$ ls /run/opengl-driver/lib/dri | grep drv_video | grep i965
> i965_drv_video.la
> i965_drv_video.so
> [cole@xeep:~]$ export LIBVA_DRIVER_NAME=i965
> [cole@xeep:~]$ GDK_BACKEND=x11 /nix/store/65n4m3rkn9q2bfcrmz2xpp61823v7cwm-chromium-72.0.3626.121/bin/chromium --log-level=9 --enable-logging=stderr --v=9 &> log.txt
> [cole@xeep:~]$ cat log.txt | grep libva
> libva error: /run/opengl-driver/lib/dri/i965_drv_video.so init failed
> [17809:17809:0305/163001.156500:ERROR:vaapi_wrapper.cc(324)] vaInitialize failed: unknown libva error
> ```
> 
> I'm wondering if this is related to my local workaround for #55975.
> 

That's weird, at least libva is resolved and in the right library search path, which is better the current state of my tree.
I added 
`
runtimeDependencies = optional VAAPISupport [ libva ];
`
but the dlopen call is still failing. Would you mind sharing your solution?

> **Attempt 2** Explicit: iHD
> If you have `intel-media-driver` installed in nixos's opengl drivers:
> 
> ```shell
> [cole@xeep:~]$ ls /run/opengl-driver/lib/dri | grep drv_video | grep iHD
> iHD_drv_video.so
> [cole@xeep:~]$ export LIBVA_DRIVER_NAME=iHD
> [cole@xeep:~]$ GDK_BACKEND=x11 /nix/store/65n4m3rkn9q2bfcrmz2xpp61823v7cwm-chromium-72.0.3626.121/bin/chromium --log-level=9 --enable-logging=stderr --v=9 &> log.txt
> [cole@xeep:~]$ cat log.txt | grep libva
> [cole@xeep:~]$ cat log.txt | grep --text vaapi
> [19095:19095:0305/163315.855345:VERBOSE2:vaapi_video_encode_accelerator.cc(202)] VaapiVideoEncodeAccelerator(): 
> [19095:19095:0305/163315.855375:VERBOSE2:vaapi_video_encode_accelerator.cc(206)] ~VaapiVideoEncodeAccelerator(): 
> [19095:19095:0305/163315.855389:VERBOSE2:vaapi_jpeg_decode_accelerator.cc(306)] ~VaapiJpegDecodeAccelerator(): Destroying VaapiJpegDecodeAccelerator
> [19095:19095:0305/163317.384730:VERBOSE2:vaapi_video_decode_accelerator.cc(198)] Initialize(): Initializing VAVDA, profile: h264 main
> [19095:19312:0305/163317.385901:VERBOSE2:vaapi_video_decode_accelerator.cc(446)] DecodeTask(): Decoder requesting a new set of surfaces
> [19095:19095:0305/163317.385941:VERBOSE2:vaapi_video_decode_accelerator.cc(499)] InitiateSurfaceSetChange(): Initiating surface set change
> [19095:19095:0305/163317.385964:VERBOSE2:vaapi_video_decode_accelerator.cc(543)] TryFinishSurfaceSetChange(): Requesting 11 pictures of size: 1280x720
> [19316:19316:0305/163317.489346:VERBOSE2:vaapi_video_encode_accelerator.cc(202)] VaapiVideoEncodeAccelerator(): 
> [19316:19316:0305/163317.489375:VERBOSE2:vaapi_video_encode_accelerator.cc(206)] ~VaapiVideoEncodeAccelerator(): 
> [19316:19316:0305/163317.489392:VERBOSE2:vaapi_jpeg_decode_accelerator.cc(306)] ~VaapiJpegDecodeAccelerator(): Destroying VaapiJpegDecodeAccelerator
> ```
> 
> [screenshot of media-internals with iHD](https://user-images.githubusercontent.com/327028/53847280-dedfd000-3f64-11e9-9f93-5eb275b5de96.png)
> 
> Does this mean it is working?

It does look like libva intialization is successful but the screenshot contradicts that as it looks like FFmpegVideoDecoder is actually used. AFAIK, HW-accelerated decoding goes through MojoVideoDecoder or GpuVideoDecoder.
Did you patch the enable-mojo patch in ?

Thanks tor your time, dude
