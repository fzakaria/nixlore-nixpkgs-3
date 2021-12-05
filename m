From: "maradotwebp" <maradotwebp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Kitty does not start more
Date: Sun, 05 Dec 2021 09:41:22 +0000
Message-ID: <80936.c986197313@nixpkgs.nixlore.dev>
In-Reply-To: <80936@nixpkgs.nixlore.dev>
References: <80936@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/80936#issuecomment-986197313
X-GitHub-Login: maradotwebp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I had the same error, `glxinfo` gave me 

```
$ glxinfo
name of display: :0
Error: couldn't find RGB GLX visual or fbconfig
```

and upgrading my system from my initial version of `21.05` to `21.11` or `unstable` did nothing for me either.

What worked was adding an option:

```diff
# "nvidia"/"nouveau" for nvidia gpu's
+ services.xserver.videoDrivers = [ "amdgpu" ];
```

NixOS 21.11 created some breaking changes here:

> services.xserver.videoDrivers no longer uses the deprecated cirrus and vesa device dependent X drivers by default. It also enables both amdgpu and nouveau drivers by default now. 

I have no idea why this causes an issue in the first place, and why this occurred for me in 21.05. Software is fickle and for every bug I try to understand two more are created elsewhere.
