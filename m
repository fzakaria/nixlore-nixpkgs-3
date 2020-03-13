From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] Gnome 3.36
Date: Fri, 13 Mar 2020 19:59:45 +0000
Message-ID: <81626.c598889152@nixpkgs.nixlore.dev>
In-Reply-To: <81626@nixpkgs.nixlore.dev>
References: <81626@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/81626#issuecomment-598889152
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes done:
* gnome-applets no longer depends on dbus-glib
* initial-setup removed some panes https://gitlab.gnome.org/GNOME/gnome-initial-setup/-/commits/3.36.0/meson_options.txt
* gnome-music needs pango (though it is probably propagated) https://gitlab.gnome.org/GNOME/gnome-music/-/commit/d323c7c203a1a5093e88144ae6ec01b02b7e3576
* gedit does only depend on amtk transitively via tepl
* g-s-d removed vino so I dropped it
* polari added thumbnailing support which needs webkitgtk
* Made the pipewire 0.3 default since daemon is only one way compatible, I think
* gnome-shell: compiling gschemas is done by postinstall

More possible changes:
* tetravex allows building [cli](https://gitlab.gnome.org/GNOME/gnome-tetravex/-/blob/79b04bc4d198fbe61d1734845f7395ce7a948b89/meson_options.txt#L1) (not sure if we want to enable it)
* Possibly patch `/bin/sh` in glib (https://gitlab.gnome.org/GNOME/glib/-/commit/2b533ca99ad07090d7090ad7389d1e85230aa618)
* gnome-builder now needs gvls for vala support: https://gitlab.gnome.org/esodan/gvls

Questions:
* gnome3.gnome-keyring: what does "remove with patch mean"?
* why does telepathy-mission-control build without this patch? https://gitlab.gnome.org/GNOME/polari/-/merge_requests/141/diffs#diff-content-373749d31532debf6a5e9a4107e2ab4b29903889 or will it be a runtime error?

More wrong commite names:
* ~~gnome-online-accounts → gnome3.gnome-online-accounts~~


Hydra is now building this:

https://hydra.nixos.org/jobset/nixpkgs/gnome#tabs-evaluations
