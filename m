From: "Anton-Latukha" <Anton-Latukha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Unable to adjust laptop monitor brightness with plasma 5.16
Date: Mon, 07 Oct 2019 13:18:00 +0000
Message-ID: <69150.c539006120@nixpkgs.nixlore.dev>
In-Reply-To: <69150@nixpkgs.nixlore.dev>
References: <69150@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/69150#issuecomment-539006120
X-GitHub-Login: Anton-Latukha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Also, there is a lot of options:
```
hardware.brightnessctl.enable
---
Enable brightnessctl in userspace. This will allow brightness control from users in the video group.


services.illum.enable
--- 
Enable illum, a daemon for controlling screen brightness with brightness buttons.


hardware.acpilight.enable
---
Enable acpilight. This will allow brightness control via xbacklight from users in the video group

```

I just use:
```
services.redshift.brightness.day/night
```
myself.

BTW, the most simple cause. Are your users are in the `video` group?
