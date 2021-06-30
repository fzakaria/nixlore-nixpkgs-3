From: "baracoder" <baracoder@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Issues with GNOME 3 and Nvidia EGLStream
Date: Wed, 30 Jun 2021 22:14:56 +0000
Message-ID: <75131.c871762106@nixpkgs.nixlore.dev>
In-Reply-To: <75131@nixpkgs.nixlore.dev>
References: <75131@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/75131#issuecomment-871762106
X-GitHub-Login: baracoder
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

With this overlay https://github.com/baracoder/nix/blob/master/overlays/egl-wayland.nix and the `nvidia_x11_beta` 470.42.01 driver, nvidia is usable with xwayland. :tada: 
`glxinfo`, unigene-valley and so far every game I started on Steam.
Only issues I have so far are that chrome does not start properly
 Workaround is to start it with some options:
```
google-chrome-stable --enable-features=UseOzonePlatform --ozone-platform=wayland
```
and in CSGO there is noticeable input delay.
