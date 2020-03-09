From: "colemickens" <colemickens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] firefox: wrapper: add libva to libs
Date: Mon, 09 Mar 2020 01:50:08 +0000
Message-ID: <81917.c596297088@nixpkgs.nixlore.dev>
In-Reply-To: <81917@nixpkgs.nixlore.dev>
References: <81917@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/81917#issuecomment-596297088
X-GitHub-Login: colemickens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looks like it's probably related to this:

```
[Child 23304: MediaPDecoder #1]: D/PlatformDecoderModule Initialising FFmpeg decoder.
[Child 23304: MediaPlayback #1]: D/PlatformDecoderModule Sandbox decoder rejects requested type
[Child 23304: MediaPDecoder #3]: D/PlatformDecoderModule Initialising VA-API FFmpeg decoder
[Child 23304: MediaPDecoder #3]: D/PlatformDecoderModule VA-API FFmpeg is disabled by platform
[Child 23304: MediaPDecoder #3]: D/PlatformDecoderModule Initialising FFmpeg decoder.
[Child 23304: MediaPlayback #1]: D/PlatformDecoderModule Sandbox decoder rejects requested type
[Child 23304: MediaPlayback #1]: D/PlatformDecoderModule Sandbox decoder rejects requested type
[Child 23304: MediaPlayback #1]: D/PlatformDecoderModule Sandbox decoder rejects requested type
[Child 23304: MediaPlayback #1]: D/PlatformDecoderModule Sandbox decoder rejects requested type
[Child 23304: MediaPDecoder #2]: D/PlatformDecoderModule Initialising FFmpeg decoder.
[Child 23304: MediaPDecoder #4]: D/PlatformDecoderModule Initialising VA-API FFmpeg decoder
[Child 23304: MediaPDecoder #4]: D/PlatformDecoderModule VA-API FFmpeg is disabled by platform
[Child 23304: MediaPDecoder #4]: D/PlatformDecoderModule Initialising FFmpeg decoder.
[Child 23304: MediaPDecoder #1]: D/PlatformDecoderModule FFmpeg init successful.
```

```
WebGL creation failed: 
* Refused to create WebGL2 context because of blacklist entry: FEATURE_FAILURE_GLXTEST_FAILED

GLXtest process failed (exited with status 1): No visuals found
```
