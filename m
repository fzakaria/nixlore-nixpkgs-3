From: "vikanezrimaya" <vikanezrimaya@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: GNOME: nautilus asks to install glib-networking to access HTTPS resources
Date: Sun, 21 Oct 2018 18:59:40 +0000
Message-ID: <48789.c431694588@nixpkgs.nixlore.dev>
In-Reply-To: <48789@nixpkgs.nixlore.dev>
References: <48789@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/48789#issuecomment-431694588
X-GitHub-Login: vikanezrimaya
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Well, is adding this to a personal overlay sufficient? I'm not sure I'm doing it right, but...
```
  gnome3                   = super.gnome3 // {
    nautilus = super.gnome3.nautilus.overrideAttrs(oldAttrs: rec {
      buildInputs = oldAttrs.buildInputs ++ [ super.gnome3.glib-networking ];
    }); 
  };  
```
