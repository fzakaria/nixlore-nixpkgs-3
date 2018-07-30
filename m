From: "colonelpanic8" <colonelpanic8@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nm-applet: not working in taffybar
Date: Mon, 30 Jul 2018 19:16:51 +0000
Message-ID: <43836.c408978706@nixpkgs.nixlore.dev>
In-Reply-To: <43836@nixpkgs.nixlore.dev>
References: <43836@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/43836#issuecomment-408978706
X-GitHub-Login: colonelpanic8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ahh so I suspect that it might be that it is:
```
 services.udev.packages = [ pkgs.gnome3.gnome-settings-daemon ];
```

that makes the difference.
