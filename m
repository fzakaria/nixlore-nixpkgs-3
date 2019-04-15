From: "hedning" <hedning@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: flatpak: Marker (markdown editor) does not start up
Date: Mon, 15 Apr 2019 23:13:04 +0000
Message-ID: <53441.c483452385@nixpkgs.nixlore.dev>
In-Reply-To: <53441@nixpkgs.nixlore.dev>
References: <53441@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/53441#issuecomment-483452385
X-GitHub-Login: hedning
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Indeed, http://docs.flatpak.org/en/latest/flatpak-command-reference.html#flatpak-run :
> Environment variables are generally passed on to the sandboxed application, with certain exceptions.

I guess we have two options here (how to apply them once):
1. mount the nix store (`flatpak run --filesystem=/nix/store:ro com.github.fabiocolacio.marker`)
2. unset `GDK_PIXBUF_MODULE_FILE` env variable (flatpak run --env=GDK_PIXBUF_MODULE_FILE= com.github.fabiocolacio.marker`)

Unsetting the environment variable seems like the least offensive thing to do here, and ~could probably be accepted by upstream as the gnome sdk includes the cache~ (upstream isn't interested).
