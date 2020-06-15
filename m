From: "nh2" <nh2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Suspend to RAM doesn't work with NVidia Prime / Thinkpad P1 Gen2
Date: Mon, 15 Jun 2020 03:45:35 +0000
Message-ID: <73494.c643886620@nixpkgs.nixlore.dev>
In-Reply-To: <73494@nixpkgs.nixlore.dev>
References: <73494@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/73494#issuecomment-643886620
X-GitHub-Login: nh2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I found an ugly workaround that makes it work on my laptop:

```nix
{
  # Workaround to make standby resume work with nvidia without getting a black screen because the display is off.
  # See https://github.com/NixOS/nixpkgs/issues/73494
  systemd.services.nvidia-resume.serviceConfig = {
    # Requires `xhost +local:` in `sessionCommands` so that root can run X commands.
    ExecStartPost = "${pkgs.xorg.xrandr}/bin/xrandr --display :0.0 --auto";
  };

  services.xserver.displayManager.sessionCommands = ''
    # Needed to fix resume on nvidia, see `nvidia-resume` section.
    # TODO: This is suboptimal but I haven't figured out yet how to make root-commands work with XAUTHORITY
    ${pkgs.xlibs.xhost}/bin/xhost +local:
  '';
}
```
