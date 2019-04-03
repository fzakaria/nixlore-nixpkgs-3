From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vapoursynth: split python module out
Date: Wed, 03 Apr 2019 08:44:27 +0000
Message-ID: <58859.c479397341@nixpkgs.nixlore.dev>
In-Reply-To: <58859@nixpkgs.nixlore.dev>
References: <58859@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/58859#issuecomment-479397341
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The only way I've found to load plugins is to create an environment with `buildEnv` containing the packages needed, then set $XDG_CONFIG_HOME/vapoursynth/vapoursynth.conf to
```
SystemPluginDir=/run/current-system/sw/lib/vapoursynth
```
I tested my setup for frame interpolation in mpv and looks good. I've never used vspipe directly, so you probably know better than me.
