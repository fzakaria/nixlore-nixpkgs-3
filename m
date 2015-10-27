From: "brodul" <brodul@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [NixOS] Xfce and i3 combination broken
Date: Tue, 27 Oct 2015 18:58:52 +0000
Message-ID: <10634.c151610180@nixpkgs.nixlore.dev>
In-Reply-To: <10634@nixpkgs.nixlore.dev>
References: <10634@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/10634#issuecomment-151610180
X-GitHub-Login: brodul
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@vcunat Suspend on lid works for the first time. Then stops working.
I know it's a bit optimistic to expect xfce and i3 work out of the box (just by configuring NixOS), but it did in 14.12 release and before.

Anyway I fixed it with the help @domenkozar . I was comparing the setup with @domenkozar which is using the unstable all the time.
So now I reproduced his settings and now it works for me.
My `configuration.nix` is the same.

I just added `.xsession` (don't forget to `chmod +x` it) to my home which overrides xserver initialization.  

```
startxfce4&
dunst&
nm-applet&
exec i3
```

It works for me. But the behavior definitely changed from 14.12 to 15.09 .
