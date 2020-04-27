From: "colemickens" <colemickens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] firefox: wrapper: add libva to libs
Date: Mon, 27 Apr 2020 11:04:17 +0000
Message-ID: <81917.c619909213@nixpkgs.nixlore.dev>
In-Reply-To: <81917@nixpkgs.nixlore.dev>
References: <81917@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/81917#issuecomment-619909213
X-GitHub-Login: colemickens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Oops. In one version of this I had actually built firefox as well. Anyway, this works with Nightly!

```
[Child 29119: MediaPlayback #1]: D/PlatformDecoderModule Sandbox decoder rejects requested type
[Child 29119: MediaPlayback #1]: D/PlatformDecoderModule Sandbox decoder rejects requested type
[Child 29119: MediaPDecoder #1]: D/PlatformDecoderModule Initialising VA-API FFmpeg decoder
[Child 29119: MediaPDecoder #2]: D/PlatformDecoderModule Initialising FFmpeg decoder.
libva info: VA-API version 1.6.0
libva info: Trying to open /run/opengl-driver/lib/dri/iHD_drv_video.so
libva info: Found init function __vaDriverInit_1_6
libva info: va_openDriver() returns 0

[h264 @ 0x7f4fe222e000] nal_unit_type: 7(SPS), nal_ref_idc: 3
[h264 @ 0x7f4fe222e000] nal_unit_type: 8(PPS), nal_ref_idc: 3
[Child 29119: MediaPDecoder #2]: D/PlatformDecoderModule VA-API FFmpeg init successful
[h264 @ 0x7f4fe222e000] nal_unit_type: 6(SEI), nal_ref_idc: 0
[h264 @ 0x7f4fe222e000] nal_unit_type: 5(IDR), nal_ref_idc: 3
[Child 29119: MediaPDecoder #2]: D/PlatformDecoderModule Choosing FFmpeg pixel format for VA-API video decoding.
[Child 29119: MediaPDecoder #2]: D/PlatformDecoderModule Requesting pixel format VAAPI_VLD
[h264 @ 0x7f4fe222e000] Format vaapi_vld chosen by get_format().
[h264 @ 0x7f4fe222e000] Format vaapi_vld requires hwaccel initialisation.
[h264 @ 0x7f4fe222e000] Considering format 0x3231564e -> nv12.
[h264 @ 0x7f4fe222e000] Picked nv12 (0x3231564e) as best match for yuv420p.
```

We can merge? In the meantime I can try to make the change for `firefox` from source too.
