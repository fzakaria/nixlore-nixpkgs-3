From: "7c6f434c" <7c6f434c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: X11: Different deviceSection for different GPU devices
Date: Sat, 03 Dec 2016 03:03:55 +0000
Message-ID: <20861.c264611852@nixpkgs.nixlore.dev>
In-Reply-To: <20861@nixpkgs.nixlore.dev>
References: <20861@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/20861#issuecomment-264611852
X-GitHub-Login: 7c6f434c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

>This configuration propagates to all my GPU devices, which is an issue. Any thoughts on how to tackle with this?

Short term dirty hack:
```
       videoDrivers = lib.mkForce [];
       drivers = [
       ({ driverName = ''nouveau"
        BusID "PCI:1:0:0'';
        name = "nouveau";
        modules = [pkgs.xorg.xf86videonouveau]; 
        })
       ({ driverName = ''intel"
        BusID "PCI:0:2:0''; 
        name = "intel";
        modules = [pkgs.xorg.xf86videointel];
        })
```

(it is like SQL injection, only with Nix!)

Long term this could be probably supported by adding some attributes 
that don't need breaking out of the quoting…
