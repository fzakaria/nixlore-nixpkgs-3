From: "emmanuelrosa" <emmanuelrosa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: xfce plugins aren't found on reboot
Date: Thu, 13 Jul 2017 18:42:38 +0000
Message-ID: <27339.c315166689@nixpkgs.nixlore.dev>
In-Reply-To: <27339@nixpkgs.nixlore.dev>
References: <27339@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/27339#issuecomment-315166689
X-GitHub-Login: emmanuelrosa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

How odd. I've never had that problem. Here are my XFCE plugins:

```
environment.systemPackages = with pkgs; [       
        xfce.xfce4_cpugraph_plugin
        xfce.xfce4-hardware-monitor-plugin
        xfce.xfce4_timer_plugin
];
```

As I understand it...

1. You add the package to `environment.systemPackages`.
2. You run `nixos-rebuild ???` - *Which command are you using here? Is it the "test" command?*
3. It works fine. *Can you clarify your steps here? I recall having to log back in to XFCE for it to detect the plugins.*
4. You reboot the machine.
5. Plugins can no longer be added, so effectively they've been removed from your environment.
6. You run `nixos-rebuild switch` after which the plugins can be used again.

So if you don't mind, please elaborate on my questions above.
