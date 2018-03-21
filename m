From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_000/100]_gnome3:_3.26_=E2=86=92_3.28?=
Date: Wed, 21 Mar 2018 07:10:45 +0000
Message-ID: <36893.c374849558@nixpkgs.nixlore.dev>
In-Reply-To: <36893@nixpkgs.nixlore.dev>
References: <36893@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36893#issuecomment-374849558
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Tested the default apps:

1. [ ] ~~The new starring function in nautilus does not do anything. No errors in console or journal.~~ See https://gitlab.gnome.org/GNOME/nautilus/issues/165
2. [x] Accerciser lacks `gobjectIntrospection` setup hook or `libwnck`, or libwnck does not build GIR.
3. [x] `gnome-photos` need `tracker-miners` after all (Settings schema 'org.freedesktop.Tracker.Miner.Files' is not installed), it should be re-added with a comment.
4. [x] tracker-miners probably need extending the patch to `SHAREDIR, "tracker", "domain-ontologies"` (`.tracker-extrac[2208]: Could not load domain ontology '(null)': Key file does not have group “DomainOntology”`)
5. [ ] `org.gtk.vfs.Daemon[807]: mkdir failed on directory /var/cache/samba: No such file or directory` sometimes floods the journal
6. [x] `org.gnome.Maps[807]: Unsatisfied dependency: GFBGraph`
7. [x] gnome-weather lacks `gobjectIntrospection` setup hook or `gnome-desktop`, or gnome-desktop does not build GIR (`JS ERROR: Error: Requiring GnomeDesktop, version none: Typelib file for namespace 'GnomeDesktop' (any)`)
8. [ ] gnome-characters: `org.gnome.Chara[1531]: JS ERROR: Error: Requiring GjsPrivate, version none: Typelib file for namespace 'Gtk', version '3.0' not found` (possibly caused by https://github.com/NixOS/nixpkgs/issues/31168)
9. [x] gnome-tweak-tool: `gtweak.gsettings.GSettingsMissingError: org.gnome.nautilus.desktop`

**Edit:** Actually, gnome-tweak-tool has been finally [renamed](https://gitlab.gnome.org/GNOME/gnome-tweaks/blob/3.28.0/NEWS) and (9) has been fixed. We should still add nautilus as a dependency.
