From: "hexop" <hexop@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: raspberry pi doesn't boot without monitor attached
Date: Wed, 16 Oct 2019 17:19:47 +0000
Message-ID: <70230.c542804434@nixpkgs.nixlore.dev>
In-Reply-To: <70230@nixpkgs.nixlore.dev>
References: <70230@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/70230#issuecomment-542804434
X-GitHub-Login: hexop
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have a 3B (not plus), and I tried the workaround adding:

~~~
boot.loader.raspberryPi.firmwareConfig = ''
    hdmi_force_hotplug=1
  '';
~~~

But it still doesn't boot if there's no HDMI plugged in. I have to add that I'm an absolute newbie to NixOS and I just set up the machine.
