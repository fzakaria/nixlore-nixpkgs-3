From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Harmonize Gnome3 Defaults
Date: Tue, 27 Aug 2019 07:39:37 +0000
Message-ID: <67522.c525180579@nixpkgs.nixlore.dev>
In-Reply-To: <67522@nixpkgs.nixlore.dev>
References: <67522@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/67522#issuecomment-525180579
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I was looking at it from NixOS perspective – that is dropping support from GNOME Shell code base. Every disabled feature means someone will probably need to rebuild the package with the feature enabled and will not be able to use the binary cache. At least with wrappers we would avoid GNOME Shell rebuild but , until #67546 is fixed, gnome-session will still be affected.

True, rebuilding anything is particually unattractive. Especially when it's just to change the executable wrapper. Also just realized decoupling `gnome-shell` from `gnome-session` would benefit Pantheon as it uses gnome-session.

> > Previously we shipped a remote desktop viewer "vinagre", not sure if there's an equivalent.
>
> I am afraid GNOME decided it belongs into Boxes, so no separate app. Well, we do have Remmina but it is far from lightweight itself.

I just did some research and it appears Ubuntu shares the same sentiment towards Boxes and the default session. They actually ship Remmina.

Though it's only a slight improvement in NixOS
```
❯ nix path-info -Sh nixpkgs.gnome3.gnome-boxes                                                                                                                       
/nix/store/lafjx4kmh8s2kajbqcy8brlz1k4ifdqj-gnome-boxes-3.32.1	   1.3G

❯ nix path-info -Sh nixpkgs.remmina                                                                                                                                  
/nix/store/l9260dv356ra8ka9766k6miv4wz1f84m-remmina-1.3.4	 946.3M
```

I wonder how much of that we get for free.

> > Well I was thinking, it's a utility linked to gnome-keyring which is a service needed default.
    So general use of the tools the DE provides us. Think of it as a utility like baobab which may not get frequent use.
>
>It is pretty small and unobtrusive so I am not against it.

Will add :+1:
