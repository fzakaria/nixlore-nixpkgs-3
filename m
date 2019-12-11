From: "romildo" <romildo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Mate DE cannot list themes
Date: Wed, 11 Dec 2019 03:41:29 +0000
Message-ID: <75445.c564366236@nixpkgs.nixlore.dev>
In-Reply-To: <75445@nixpkgs.nixlore.dev>
References: <75445@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/75445#issuecomment-564366236
X-GitHub-Login: romildo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Is the value of `XDG_DATA_DIRS` clobbered in the session?
> In an unwrapped program like `xterm`, what is its value?

In `xterm` in a VM with almost only Mate installed:

```
$echo $XDG_CONFIG_DIRS | tr : '\n'
/nix/store/abb0knw83nn9x25p7j42m6gfrdzs8brx-mate-panel-1.22.2/share
/nix/store/jvc90dyh5lbnqbv8r8nw4ny9rdw8zni2-gtk+3-3.24.12/share/gsettings-schemas/gtk+3-3.24.12
/nix/store/rad6nz9q72i0j20556pdn3wf285jzyyb-gsettings-desktop-schemas-3.34.0/share/gsettings-schemas/gsettings-desktop-schemas-3.34.0
/nix/store/h8f8xm3ns72afribk97slczrj6bwzjsq-libmateweather-1.22.1/share/gsettings-schemas/libmateweather-1.22.1
/nix/store/0vcm489ksxris7h7pdgfayzr7y6xjkhs-mate-desktop-1.22.2/share/gsettings-schemas/mate-desktop-1.22.2
/nix/store/jvc90dyh5lbnqbv8r8nw4ny9rdw8zni2-gtk+3-3.24.12/share/gsettings-schemas/gtk+3-3.24.12
/nix/store/rad6nz9q72i0j20556pdn3wf285jzyyb-gsettings-desktop-schemas-3.34.0/share/gsettings-schemas/gsettings-desktop-schemas-3.34.0
/nix/store/h8f8xm3ns72afribk97slczrj6bwzjsq-libmateweather-1.22.1/share/gsettings-schemas/libmateweather-1.22.1
/nix/store/0vcm489ksxris7h7pdgfayzr7y6xjkhs-mate-desktop-1.22.2/share/gsettings-schemas/mate-desktop-1.22.2
/nix/store/jvc90dyh5lbnqbv8r8nw4ny9rdw8zni2-gtk+3-3.24.12/share/gsettings-schemas/gtk+3-3.24.12
/nix/store/rad6nz9q72i0j20556pdn3wf285jzyyb-gsettings-desktop-schemas-3.34.0/share/gsettings-schemas/gsettings-desktop-schemas-3.34.0
/nix/store/h8f8xm3ns72afribk97slczrj6bwzjsq-libmateweather-1.22.1/share/gsettings-schemas/libmateweather-1.22.1
/nix/store/0vcm489ksxris7h7pdgfayzr7y6xjkhs-mate-desktop-1.22.2/share/gsettings-schemas/mate-desktop-1.22.2
/nix/store/jvc90dyh5lbnqbv8r8nw4ny9rdw8zni2-gtk+3-3.24.12/share/gsettings-schemas/gtk+3-3.24.12
/nix/store/jvc90dyh5lbnqbv8r8nw4ny9rdw8zni2-gtk+3-3.24.12/share/gsettings-schemas/gtk+3-3.24.12
/nix/store/rad6nz9q72i0j20556pdn3wf285jzyyb-gsettings-desktop-schemas-3.34.0/share/gsettings-schemas/gsettings-desktop-schemas-3.34.0
/nix/store/rad6nz9q72i0j20556pdn3wf285jzyyb-gsettings-desktop-schemas-3.34.0/share/gsettings-schemas/gsettings-desktop-schemas-3.34.0
/nix/store/h8f8xm3ns72afribk97slczrj6bwzjsq-libmateweather-1.22.1/share/gsettings-schemas/libmateweather-1.22.1
/nix/store/h8f8xm3ns72afribk97slczrj6bwzjsq-libmateweather-1.22.1/share/gsettings-schemas/libmateweather-1.22.1
/nix/store/0vcm489ksxris7h7pdgfayzr7y6xjkhs-mate-desktop-1.22.2/share/gsettings-schemas/mate-desktop-1.22.2
/nix/store/0vcm489ksxris7h7pdgfayzr7y6xjkhs-mate-desktop-1.22.2/share/gsettings-schemas/mate-desktop-1.22.2
/nix/store/jvc90dyh5lbnqbv8r8nw4ny9rdw8zni2-gtk+3-3.24.12/share/gsettings-schemas/gtk+3-3.24.12
/nix/store/jvc90dyh5lbnqbv8r8nw4ny9rdw8zni2-gtk+3-3.24.12/share/gsettings-schemas/gtk+3-3.24.12
/nix/store/rad6nz9q72i0j20556pdn3wf285jzyyb-gsettings-desktop-schemas-3.34.0/share/gsettings-schemas/gsettings-desktop-schemas-3.34.0
/nix/store/rad6nz9q72i0j20556pdn3wf285jzyyb-gsettings-desktop-schemas-3.34.0/share/gsettings-schemas/gsettings-desktop-schemas-3.34.0
/nix/store/h8f8xm3ns72afribk97slczrj6bwzjsq-libmateweather-1.22.1/share/gsettings-schemas/libmateweather-1.22.1
/nix/store/h8f8xm3ns72afribk97slczrj6bwzjsq-libmateweather-1.22.1/share/gsettings-schemas/libmateweather-1.22.1
/nix/store/0vcm489ksxris7h7pdgfayzr7y6xjkhs-mate-desktop-1.22.2/share/gsettings-schemas/mate-desktop-1.22.2
/nix/store/0vcm489ksxris7h7pdgfayzr7y6xjkhs-mate-desktop-1.22.2/share/gsettings-schemas/mate-desktop-1.22.2
/nix/store/abb0knw83nn9x25p7j42m6gfrdzs8brx-mate-panel-1.22.2/share/gsettings-schemas/mate-panel-1.22.2
/nix/store/abb0knw83nn9x25p7j42m6gfrdzs8brx-mate-panel-1.22.2/share/gsettings-schemas/mate-panel-1.22.2
/nix/store/abb0knw83nn9x25p7j42m6gfrdzs8brx-mate-panel-1.22.2/share/gsettings-schemas/mate-panel-1.22.2
/nix/store/jvc90dyh5lbnqbv8r8nw4ny9rdw8zni2-gtk+3-3.24.12/share
/nix/store/akhmqd9ikvhkpfxhkmmzdxsinl83dlv3-cups-2.3.0/share
/nix/store/h8f8xm3ns72afribk97slczrj6bwzjsq-libmateweather-1.22.1/share
/nix/store/0vcm489ksxris7h7pdgfayzr7y6xjkhs-mate-desktop-1.22.2/share
/nix/store/j0yk5l9adrakrg2c9i63klxpwp1ha75y-hicolor-icon-theme-0.17/share
/nix/store/jvc90dyh5lbnqbv8r8nw4ny9rdw8zni2-gtk+3-3.24.12/share
/nix/store/akhmqd9ikvhkpfxhkmmzdxsinl83dlv3-cups-2.3.0/share
/nix/store/h8f8xm3ns72afribk97slczrj6bwzjsq-libmateweather-1.22.1/share
/nix/store/0vcm489ksxris7h7pdgfayzr7y6xjkhs-mate-desktop-1.22.2/share
/nix/store/j0yk5l9adrakrg2c9i63klxpwp1ha75y-hicolor-icon-theme-0.17/share
/nix/store/d8xbqgg2nzxaxwixl0xid1w87inrv0w0-mate-session-manager-1.22.2/share
/nix/store/jvc90dyh5lbnqbv8r8nw4ny9rdw8zni2-gtk+3-3.24.12/share/gsettings-schemas/gtk+3-3.24.12
/nix/store/rad6nz9q72i0j20556pdn3wf285jzyyb-gsettings-desktop-schemas-3.34.0/share/gsettings-schemas/gsettings-desktop-schemas-3.34.0
/nix/store/0vcm489ksxris7h7pdgfayzr7y6xjkhs-mate-desktop-1.22.2/share/gsettings-schemas/mate-desktop-1.22.2
/nix/store/jvc90dyh5lbnqbv8r8nw4ny9rdw8zni2-gtk+3-3.24.12/share/gsettings-schemas/gtk+3-3.24.12
/nix/store/rad6nz9q72i0j20556pdn3wf285jzyyb-gsettings-desktop-schemas-3.34.0/share/gsettings-schemas/gsettings-desktop-schemas-3.34.0
/nix/store/0vcm489ksxris7h7pdgfayzr7y6xjkhs-mate-desktop-1.22.2/share/gsettings-schemas/mate-desktop-1.22.2
/nix/store/d8xbqgg2nzxaxwixl0xid1w87inrv0w0-mate-session-manager-1.22.2/share/gsettings-schemas/mate-session-manager-1.22.2
/nix/store/jvc90dyh5lbnqbv8r8nw4ny9rdw8zni2-gtk+3-3.24.12/share
/nix/store/akhmqd9ikvhkpfxhkmmzdxsinl83dlv3-cups-2.3.0/share
/nix/store/0vcm489ksxris7h7pdgfayzr7y6xjkhs-mate-desktop-1.22.2/share
/nix/store/j0yk5l9adrakrg2c9i63klxpwp1ha75y-hicolor-icon-theme-0.17/share
/nix/store/jvc90dyh5lbnqbv8r8nw4ny9rdw8zni2-gtk+3-3.24.12/share
/nix/store/akhmqd9ikvhkpfxhkmmzdxsinl83dlv3-cups-2.3.0/share
/nix/store/0vcm489ksxris7h7pdgfayzr7y6xjkhs-mate-desktop-1.22.2/share
/nix/store/j0yk5l9adrakrg2c9i63klxpwp1ha75y-hicolor-icon-theme-0.17/share
/home/guest/.nix-profile/share
/etc/profiles/per-user/guest/share
/nix/var/nix/profiles/default/share
/run/current-system/sw/share
/nix/store/dcffzy3j584i2w5xd2vqkniibxnjw55h-atril-1.22.2/share/gsettings-schemas/atril-1.22.2
/nix/store/cxzmcn9xd5z1rxc9qgs40hk12lgb7dyp-caja-extensions-1.22.1/share/gsettings-schemas/caja-extensions-1.22.1
/nix/store/y9rzv8gw6clyd6z2lldyaii5djzyfkn8-engrampa-1.22.2/share/gsettings-schemas/engrampa-1.22.2
/nix/store/8rd5gk4irsclqqmrbasaqylhjz3mz412-mate-control-center-1.22.2/share/gsettings-schemas/mate-control-center-1.22.2
```
