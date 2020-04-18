From: "energizah" <energizah@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Issue when setting primary display with xrandrHeads
Date: Sat, 18 Apr 2020 07:33:03 +0000
Message-ID: <30796.c615680290@nixpkgs.nixlore.dev>
In-Reply-To: <30796@nixpkgs.nixlore.dev>
References: <30796@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/30796#issuecomment-615680290
X-GitHub-Login: energizah
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I had the same issue and this worked for me.

```nix
{
  services.xserver.displayManager.setupCommands = ''
  ${pkgs.xlibs.xrandr}/bin/xrandr --output HDMI-1 --left-of DP-1
  '';
}
```
