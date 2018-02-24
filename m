From: "vitiral" <vitiral@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: networkmanagerapplet doesn't find icons as user package
Date: Sat, 24 Feb 2018 16:52:13 +0000
Message-ID: <32730.c368241813@nixpkgs.nixlore.dev>
In-Reply-To: <32730@nixpkgs.nixlore.dev>
References: <32730@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/32730#issuecomment-368241813
X-GitHub-Login: vitiral
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This also happens when attempting to start networkmanagerapplet as a service:

```
  systemd.user.services."network-manager-applet" = {
    enable = true;
    description = "Start the network manager applet";
    wantedBy = [ "default.target" ];
    serviceConfig.Type = "forking";
    serviceConfig.Restart = "always";
    serviceConfig.RestartSec = 2;
    serviceConfig.ExecStart = "${pkgs.networkmanagerapplet}/bin/nm-applet";
    environment = {
       XDG_DATA_DIRS = "${pkgs.networkmanagerapplet}/bin/nm-applet/share";
    };
  };
```

> Note: Adding the `XDG_DATA_DIRS` to the environment did **not** resolve the issue.

The service works fine, but the icon is a red-error icon even though wifi is connected.

Would love some help if anyone has any ideas!

Edit: I'm using `i3` as my WM, not that I think that matters.
