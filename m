From: "uzytkownik" <uzytkownik@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Setting libglvnd as a opengl driver does not put other OpenGL drivers in /run/opengl-driver
Date: Fri, 15 May 2020 02:50:11 +0000
Message-ID: <87470.c628995784@nixpkgs.nixlore.dev>
In-Reply-To: <87470@nixpkgs.nixlore.dev>
References: <87470@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/87470#issuecomment-628995784
X-GitHub-Login: uzytkownik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think I misunderstood configuration. The nvidia_x11 already use libglvnd but it requires adding:

```
hardware.opengl.extraPackages = [ pkgs.mesa_drivers ];
```

to support iGPU.
