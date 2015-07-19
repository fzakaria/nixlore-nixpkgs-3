From: "badmutex" <badmutex@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Chromium doesn't see WideVine component needed by Netflix, even if enabled
Date: Sun, 19 Jul 2015 04:45:19 +0000
Message-ID: <8479.c122625444@nixpkgs.nixlore.dev>
In-Reply-To: <8479@nixpkgs.nixlore.dev>
References: <8479@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/8479#issuecomment-122625444
X-GitHub-Login: badmutex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I see this as well.

In my `~/.nixpkgs/config.nix`:

```
  allowUnfree = true;

  chromium = {
    enablePepperFlash = true;
    enablePepperPDF = true;
    enableWideVine = true;
  };
```

From `chrome://version` (full content below) I see that the widevide `.so` exists:

```
$ file /nix/store/kc99yzqnb51idfc17vz7y4y4h4136lk5-chromium-binary-plugins-widevine/lib/libwidevinecdmadapter.so
/nix/store/kc99yzqnb51idfc17vz7y4y4h4136lk5-chromium-binary-plugins-widevine/lib/libwidevinecdmadapter.so: ELF 64-bit LSB shared object, x86-64, version 1 (SYSV), dynamically linked, BuildID[sha1]=a31ee5335effa7e3b8724bc6a448b4146cbaeebc, stripped
```

Contents of `chrome://version`:

```
Chromium    43.0.2357.124 (Developer Build) (64-bit)
Revision    11832b02dce94758da67c44a4bdbf1ab191a0d99
OS  Linux 
Blink   537.36 (@196519)
JavaScript  V8 4.3.61.27
Flash   18.0.0.160
User Agent  Mozilla/5.0 (X11; Linux x86_64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/43.0.2357.124 Safari/537.36
Command Line    /nix/store/pdia27w9l97gxqivra7vxy07510hn8z9-chromium-43.0.2357.124/libexec/chromium/chromium --ppapi-flash-path=/nix/store/whgnhqh8vbwkxxy1wgz0xiwxi57shmms-chromium-binary-plugins-flash/lib/libpepflashplayer.so --ppapi-flash-version=18.0.0.160 --register-pepper-plugins=/nix/store/kc99yzqnb51idfc17vz7y4y4h4136lk5-chromium-binary-plugins-widevine/lib/libwidevinecdmadapter.so#Widevine Content Decryption Module#Playback of encrypted HTML audio/video content:application/x-ppapi-widevine-cdm --flag-switches-begin --flag-switches-end
Executable Path /nix/store/pdia27w9l97gxqivra7vxy07510hn8z9-chromium-43.0.2357.124/libexec/chromium/chromium
```
