From: "peterhoeg" <peterhoeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Unable to adjust laptop monitor brightness with plasma 5.16
Date: Fri, 01 Nov 2019 03:50:48 +0000
Message-ID: <69150.c548656415@nixpkgs.nixlore.dev>
In-Reply-To: <69150@nixpkgs.nixlore.dev>
References: <69150@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/69150#issuecomment-548656415
X-GitHub-Login: peterhoeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Turns out that the ```ideapad_laptop``` module created a 2nd brightness device in addition to ```intel_backlight```. Moving the slider made ```ideapad/brightness``` change which meant that the actual brightness didn't change. The fix:
```
boot.blacklistedKernelModules = [ "ideapad_laptop" ];
```
