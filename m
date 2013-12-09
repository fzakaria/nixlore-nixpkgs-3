From: "7c6f434c" <7c6f434c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] ncurses: fix includedir setting
Date: Mon, 09 Dec 2013 07:09:31 +0000
Message-ID: <1343.c30109272@nixpkgs.nixlore.dev>
In-Reply-To: <1343@nixpkgs.nixlore.dev>
References: <1343@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/1343#issuecomment-30109272
X-GitHub-Login: 7c6f434c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I successfully rebuilt my whole system with this.
> 
> Or actually, I had to remove virt-manager from the configuration.nix because it couldn't download its firefox source dependency:
> 
> ```
> $ nix-build -A virtmanager
> these derivations will be built:
>  /nix/store/digy0wdnhwb6pdgi60n5fhg0120hadd7-virt-manager-0.9.1.drv
>  /nix/store/l7kagssp86bj7h46yf3ffsm6kvc5qjmh-firefox-3.6.27.source.tar.bz2.drv
>  /nix/store/p1jypfh7vgfmp1l2kz87d96zy0dx01hn-gtk-vnc-0.4.2.drv
>  /nix/store/wzya5l872m0y14j06z5y530yqmaafa72-xulrunner-1.9.2.27.drv
> building path(s) `/nix/store/vf8dk66xa63wx4hfss5aa1gxdmvxxxbq-firefox-3.6.27.source.tar.bz2'
> 
> trying http://releases.mozilla.org/pub/mozilla.org/firefox/releases/3.6.27/source/firefox-3.6.27.source.tar.bz2
>  % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
>                                 Dload  Upload   Total   Spent    Left  Speed
>  0     0    0     0    0     0      0      0 --:--:-- --:--:-- --:--:--     0
> curl: (22) The requested URL returned error: 404 Not Found
> error: cannot download firefox-3.6.27.source.tar.bz2 from any mirror
> builder for `/nix/store/l7kagssp86bj7h46yf3ffsm6kvc5qjmh-firefox-3.6.27.source.tar.bz2.drv' failed with exit code 1
> cannot build derivation `/nix/store/wzya5l872m0y14j06z5y530yqmaafa72-xulrunner-1.9.2.27.drv': 1 dependencies couldn't be built
> cannot build derivation `/nix/store/p1jypfh7vgfmp1l2kz87d96zy0dx01hn-gtk-vnc-0.4.2.drv': 1 dependencies couldn't be built
> cannot build derivation `/nix/store/digy0wdnhwb6pdgi60n5fhg0120hadd7-virt-manager-0.9.1.drv': 1 dependencies couldn't be built
> error: build of `/nix/store/digy0wdnhwb6pdgi60n5fhg0120hadd7-virt-manager-0.9.1.drv' failed
> ```
> 
> But that's unrelated. I was just surprised to see the firefox dependency....

It is fixed in master for some times…

GTK-VNC uses XUL for some parts of UI, I guess
