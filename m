From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] doc: add GNOME
Date: Thu, 27 Dec 2018 02:44:23 +0000
Message-ID: <43150.c450060363@nixpkgs.nixlore.dev>
In-Reply-To: <43150@nixpkgs.nixlore.dev>
References: <43150@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43150#issuecomment-450060363
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Unfortunately, there is no other way – you either include an icon theme in the package’s closure, or you might not have icons on insufficiently configured systems. (Side note: It would be nice to have a [mechanism for specifying system dependencies](https://github.com/NixOS/nixpkgs/issues/52777#issuecomment-449866799) but we are not there yet.)

In my opinion, if you do not use DE, you are expected to create it yourself.

```
xdg.icons.enable = true;
environment.systemPackages = [ pkgs.gnome3.adwaita-icon-theme ];
```

should be enough.

I really need to write a chapter on creating a baseline freedesktop system though, as many NixOS users run some kind of bare-bones WM.
