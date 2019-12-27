From: "hedning" <hedning@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: sway: display manager integration fails with gdm
Date: Fri, 27 Dec 2019 14:54:17 +0000
Message-ID: <76576.c569285249@nixpkgs.nixlore.dev>
In-Reply-To: <76576@nixpkgs.nixlore.dev>
References: <76576@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/76576#issuecomment-569285249
X-GitHub-Login: hedning
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So there's a bug where GDM will fall back to X when the gnome desktop isn't enabled: https://github.com/NixOS/nixpkgs/issues/76169. This prevents GDM launching wayland sessions.

This is a quick fix you can apply in your own config (though you'll get broken gnome desktop entries):
```
    systemd.packages = with pkgs.gnome3; [ gnome-session gnome-shell];
    environment.systemPackages = with pkgs.gnome3; [ adwaita-icon-theme ];

```
