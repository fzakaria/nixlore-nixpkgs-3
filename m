From: "hedning" <hedning@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Gnome shell 3.36.1
Date: Fri, 10 Apr 2020 09:40:28 +0000
Message-ID: <84792.c611960993@nixpkgs.nixlore.dev>
In-Reply-To: <84792@nixpkgs.nixlore.dev>
References: <84792@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/84792#issuecomment-611960993
X-GitHub-Login: hedning
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hmm, right, I'm not actually able launch the extension app, getting this error:
```
april 10 11:37:07 x230 gjs[6098]: JS ERROR: Error: Requiring Gtk, version 3.0: Typelib file for namespace 'Gtk', version '3.0' not found
                                  @resource:///org/gnome/Shell/Extensions/js/main.js:6:17
                                  start@resource:///org/gnome/gjs/modules/script/package.js:206:5
                                  @/nix/store/v4cqz1r08gfvhfyrxq957di3f7iiqfwp-gnome-shell-3.36.1/share/gnome-shell/org.gnome.Shell.Extensions:1:17
```
I tested things in a nested wayland shell, and that happened to fix the issue (probably seeded the environment with the correct typelib paths).

@jtojnar you're able to launch the extension app?
