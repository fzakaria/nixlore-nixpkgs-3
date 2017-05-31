From: "avnik" <avnik@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qtile: Fix using qtile together with desktop
Date: Wed, 31 May 2017 23:54:09 +0000
Message-ID: <26277.c305350372@nixpkgs.nixlore.dev>
In-Reply-To: <26277@nixpkgs.nixlore.dev>
References: <26277@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/26277#issuecomment-305350372
X-GitHub-Login: avnik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

On Wed, May 31, 2017 at 04:36:37PM -0700, Jörg Thalheim wrote:

> > @@ -15,7 +15,7 @@ in
>      services.xserver.windowManager.session = [{
>        name = "qtile";
>        start = ''
> -        ${pkgs.qtile}/bin/qtile
> +        ${pkgs.qtile}/bin/qtile &
> 
> Can you add more context, how the bug becomes visible?
> 

All WMs/Desktops in NixOS implemented as:

'''
    start = ''
      ${pkg.wm}/bin/command &
      waitPID=$!
    '';
'''

These statements issued for WM first, then for DE second.
Then it finish with ``wait $waitPID`` (in generated xsession).


So when we have ``qtile`` without ``&`` -- xsession blocks, till qtile
termination. Then desktop binary executed, when  wm already
terminated, and X server gone.
