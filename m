From: "colemickens" <colemickens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: WideVine is missing even though it's enabled
Date: Wed, 10 Feb 2016 23:24:06 +0000
Message-ID: <12840.c182632798@nixpkgs.nixlore.dev>
In-Reply-To: <12840@nixpkgs.nixlore.dev>
References: <12840@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/12840#issuecomment-182632798
X-GitHub-Login: colemickens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
$ cat "$(command -v chromium)"
#! /nix/store/pnc8xc1dh3cy4migfipfmzy3ad7snz99-bash-4.3-p42/bin/bash -e
export 'NIX_CHROMIUM_PLUGIN_PATH_WIDEVINE'='/nix/store/ylhal8gkzq8lfr9p2z3m5xw50wpbbjm7-chromium-binary-plugins-widevine/lib'
exec /nix/store/vylz20c7ifg27pvkdrcprv8yrn6dgsm9-chromium-49.0.2593.0/libexec/chromium/chromium '--ppapi-flash-path=/nix/store/5bz75h4hk1nxbzak1rf7s207gipd6cgq-chromium-binary-plugins-flash/lib/libpepflashplayer.so' '--ppapi-flash-version=/nix/store/5bz75h4hk1nxbzak1rf7s207gipd6cgq-chromium-binary-plugins-flashVersion' '--register-pepper-plugins=/nix/store/ylhal8gkzq8lfr9p2z3m5xw50wpbbjm7-chromium-binary-plugins-widevine/lib/libwidevinecdmadapter.so#Widevine Content Decryption Module#Playback of encrypted HTML audio/video content;application/x-ppapi-widevine-cdm' "${extraFlagsArray[@]}" "$@"
```

Relevant line, I believe:

--register-pepper-plugins=/nix/store/ylhal8gkzq8lfr9p2z3m5xw50wpbbjm7-chromium-binary-plugins-widevine/lib/libwidevinecdmadapter.so#Widevine Content Decryption Module#Playback of encrypted HTML audio/video content;application/x-ppapi-widevine-cdm'
