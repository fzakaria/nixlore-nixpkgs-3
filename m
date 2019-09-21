From: "mudrii" <mudrii@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Unable to adjust laptop monitor brightness with plasma 5.16
Date: Sat, 21 Sep 2019 04:39:15 +0000
Message-ID: <69150.c533767077@nixpkgs.nixlore.dev>
In-Reply-To: <69150@nixpkgs.nixlore.dev>
References: <69150@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/69150#issuecomment-533767077
X-GitHub-Login: mudrii
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

do you have udev rule in place?
I am using i3 and what worked for me is on Lenovo Thinkpad p53

```sh
  #  environment.systemPackages = with pkgs; [ xorg.xbacklight ];
    services.udev = {
        extraRules = ''
          ACTION=="add", SUBSYSTEM=="backlight", RUN+="${pkgs.coreutils}/bin/chgrp video %S%p/brightness", RUN+="${pkgs.coreutils}  /bin/chmod g+w %S%p/brightness"
        '';
    };   
```
