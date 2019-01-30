From: "ivan" <ivan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] chromium: 71.0.3578.98 -> 72.0.3626.81
Date: Wed, 30 Jan 2019 22:09:46 +0000
Message-ID: <54960.c459129846@nixpkgs.nixlore.dev>
In-Reply-To: <54960@nixpkgs.nixlore.dev>
References: <54960@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/54960#issuecomment-459129846
X-GitHub-Login: ivan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Do not merge, I am not hearing any sound output with ALSA in Chromium 72:

```
ALSA lib conf.c:3943:(snd_config_update_r) Cannot access file /nix/store/z6xww8cyf59sld729qinzh6ji51kq6ap-alsa-lib-1.1.7/share/alsa/alsa.conf
ALSA lib conf.c:3943:(snd_config_update_r) Cannot access file /nix/store/z6xww8cyf59sld729qinzh6ji51kq6ap-alsa-lib-1.1.7/share/alsa/alsa.conf
[...]
ALSA lib conf.c:3943:(snd_config_update_r) Cannot access file /nix/store/z6xww8cyf59sld729qinzh6ji51kq6ap-alsa-lib-1.1.7/share/alsa/alsa.conf
ALSA lib pcm.c:2636:(snd_pcm_open_noupdate) Unknown PCM default
ALSA lib conf.c:3943:(snd_config_update_r) Cannot access file /nix/store/z6xww8cyf59sld729qinzh6ji51kq6ap-alsa-lib-1.1.7/share/alsa/alsa.conf
ALSA lib pcm.c:2636:(snd_pcm_open_noupdate) Unknown PCM plug:default
```

71 works fine.
