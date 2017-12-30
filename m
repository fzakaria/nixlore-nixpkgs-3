From: "lukateras" <lukateras@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] steam: add wrapper testing for libGL
Date: Sat, 30 Dec 2017 21:16:00 +0000
Message-ID: <33213.c354568805@nixpkgs.nixlore.dev>
In-Reply-To: <33213@nixpkgs.nixlore.dev>
References: <33213@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/33213#issuecomment-354568805
X-GitHub-Login: lukateras
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

While it would make Steam start, to make it actually work one would also need to enable `hardware.pulseaudio.support32Bit`. Also, if `glxinfo` doesn't run, we can say for sure that Steam won't start, so warning message could be worded more confidently. For example:

```
**
WARNING: Steam is not set up. Add the following options to /etc/nixos/configuration.nix
and then run `sudo nixos-rebuild switch`:
{ 
  hardware.opengl.driSupport32Bit = true;
  hardware.pulseaudio.support32Bit = true;
}
**
```

Also, Steam can be installed on other Linux distributions and not just NixOS. It should check if `/host/etc/NIXOS` file exists.
