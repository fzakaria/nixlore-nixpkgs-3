From: "rikhuijzer" <rikhuijzer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] rofi-emoji: init at 2.1.2
Date: Mon, 08 Aug 2022 12:11:58 +0000
Message-ID: <83753.c1208046462@nixpkgs.nixlore.dev>
In-Reply-To: <83753@nixpkgs.nixlore.dev>
References: <83753@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/83753#issuecomment-1208046462
X-GitHub-Login: rikhuijzer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'll leave it here since it isn't clearly documented. To install `rofi-emoji` globally on NixOS, use
```
environment.systemPackages = with pkgs; [
  (rofi.override { plugins = [ rofi-emoji ]; })
  [...]
];
```
And to link the emoji picker to, say, `mod+u` in i3wm use
```
bindsym $mod+u exec "rofi -modi emoji -show emoji"
```
With that, pressing `mod+u` will open the emoji picker and pressing `return` on one of the emoji will past it in the active window.
