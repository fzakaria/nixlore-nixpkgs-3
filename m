From: "jcumming" <jcumming@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Gratuitous Space Battles. Needs libcurl.so.3, so put an old version curl
Date: Tue, 01 Oct 2013 05:54:44 +0000
Message-ID: <975.c25427011@nixpkgs.nixlore.dev>
In-Reply-To: <975@nixpkgs.nixlore.dev>
References: <975@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/975#issuecomment-25427011
X-GitHub-Login: jcumming
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Voila! i686 support. That was surprisingly painless. 

There is a problem with alsa plugins running the i686 version on x86_64, but I think that might be a problem with the alsaPlugins expression, as it is trying to open 64 bit shared objects in a 32 bit application. 

```
ALSA lib dlmisc.c:236:(snd1_dlobj_cache_get) Cannot open shared library /nix/store/gybasprn1s8n4w2vcrn62kilqpk7ms74-alsa-plugins-1.0.26/lib/alsa-lib/libasound_module_pcm_pulse.so
ALSA lib dlmisc.c:236:(snd1_dlobj_cache_get) Cannot open shared library /nix/store/gybasprn1s8n4w2vcrn62kilqpk7ms74-alsa-plugins-1.0.26/lib/alsa-lib/libasound_module_pcm_pulse.so
AL lib: alsa.c:379: Could not open playback device 'default': No such device or address
```
