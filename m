From: "colemickens" <colemickens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: WideVine is missing even though it's enabled
Date: Sat, 06 Feb 2016 05:27:21 +0000
Message-ID: <12840.c180691824@nixpkgs.nixlore.dev>
In-Reply-To: <12840@nixpkgs.nixlore.dev>
References: <12840@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/12840#issuecomment-180691824
X-GitHub-Login: colemickens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
$ pwd
/n/s/5fq7lp2jvqpmjfnk151ldx0k7vh03mgb-chromium-binary-plugins-widevine
$ cat nix-support/wrapper-flags
'--add-flags' ''\''--register-pepper-plugins=$widevine/lib/libwidevinecdmadapter.so#Widevine Content Decryption Module#Playback of encrypted HTML audio/video content;application/x-ppapi-widevine-cdm'\''' '--set' ''\''NIX_CHROMIUM_PLUGIN_PATH_WIDEVINE'\''' ''\''/nix/store/5fq7lp2jvqpmjfnk151ldx0k7vh03mgb-chromium-binary-plugins-widevine/lib'\'''
```

Particularly:

''\''--register-pepper-plugins=$widevine/lib/libwidevinecdmadapter.so#Widevine Content Decryption Module#Playback of encrypted HTML audio/video content;application/x-ppapi-widevine-cdm'\'''
