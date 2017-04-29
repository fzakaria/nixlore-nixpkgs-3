From: "pbogdan" <pbogdan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: gnome3.aisleriot: Build failure
Date: Sat, 29 Apr 2017 09:27:42 +0000
Message-ID: <25313.c298158124@nixpkgs.nixlore.dev>
In-Reply-To: <25313@nixpkgs.nixlore.dev>
References: <25313@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/25313#issuecomment-298158124
X-GitHub-Login: pbogdan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I believe this needs dependencies update:

```
$ nix-env -qaP -f . | grep guile
guile_1_8                                                 guile-1.8.8
guile_2_0                                                 guile-2.0.13
guile                                                     guile-2.2.0
guileCairo                                                guile-cairo-1.4.1
guileGnome                                                guile-gnome-platform-2.16.4
guile_lib                                                 guile-lib-0.2.2
guileLint                                                 guile-lint-14
guile_ncurses                                             guile-ncurses-1.7
guile-opengl                                              guile-opengl-0.1.0
guile-sdl                                                 guile-sdl-0.5.1
guile-sdl2                                                guile-sdl2-0.1.0
guile-xcb                                                 guile-xcb-1.3
```

as `guile` now refers to version 2.2.0. Seems to build fine on my end with `guile_2_0`.
