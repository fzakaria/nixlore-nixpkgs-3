From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: geary crashes on startup
Date: Thu, 09 Jan 2020 23:24:52 +0000
Message-ID: <77397.c572803233@nixpkgs.nixlore.dev>
In-Reply-To: <77397@nixpkgs.nixlore.dev>
References: <77397@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/77397#issuecomment-572803233
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Edit: didn't see your answer, this is irrelevant**


In the sway screenshot it crashes because of some graphics-context-related foo, which is a problem I did not have with my sway configuration on real hardware. The first problem I ran into on my installation can be reproduced with this third example (but should also appear in test setup 2 once the graphics problem is solved).

**Test setup 3**

```
{ pkgs, ... }:

{
  users.users.pbb = {
    initialPassword = "foobar";
    isNormalUser = true;
    packages = with pkgs; [
      gnome3.geary
    ];
  };
  services.xserver.enable = true;
  services.xserver.desktopManager.lxqt.enable = true;
}
```

$ nixos-rebuild build-vm -I nixos-config=foo.nix
$ ./result/bin/run-nixos-vm -vga qxl

Result:
![screenshot](https://user-images.githubusercontent.com/3250809/72112853-25e5e100-333f-11ea-8d14-4fc3a8a201bf.png)
