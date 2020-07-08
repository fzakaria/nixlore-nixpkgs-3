From: "tobiasBora" <tobiasBora@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: libinput binaries are non-functional (missing python/evdev?)
Date: Wed, 08 Jul 2020 09:17:35 +0000
Message-ID: <48252.c655398615@nixpkgs.nixlore.dev>
In-Reply-To: <48252@nixpkgs.nixlore.dev>
References: <48252@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/48252#issuecomment-655398615
X-GitHub-Login: tobiasBora
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Any news about that issue? Or at least is there any way to temporary fix the issue locally? I tried:

```
[me@nixos:~]$ nix-shell -p libinput -p libevdev -p python3 "python3.withPackages(ps: with ps; [evdev])"

[nix-shell:~]$ sudo libinput measure touchpad-pressure
Error: No module named 'libevdev'
One or more python modules are missing. Please install those modules and re-run this tool.
```

but it does not work...
