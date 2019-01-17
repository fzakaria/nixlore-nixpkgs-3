From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nixos/dconf: Allow creating custom databases
Date: Thu, 17 Jan 2019 05:12:58 +0000
Message-ID: <54150@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/54150
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

GLib’s [GSettings](https://developer.gnome.org/gio/stable/GSettings.html#GSettings.description) system stores application settings in one of supported backends and uses compiled schemas (located in `$XDG_DATA_DIRS/glib-2.0/schemas/gschemas.compiled`) to determine type and default value of configuration keys. The schemas are compiled from XML files provided by applications and optionally, the default value can be changed by _overrides_.

#### Current situation
At the moment, we [use](https://github.com/NixOS/nixpkgs/blob/cd29409a4594ce0fbe82e375ae921c1f6d41a7f6/nixos/modules/services/x11/desktop-managers/gnome3.nix#L26-L45) GSettings overrides to declaratively change settings for GNOME & co., relying on the overridden default value. While this is great for non-important things like distribution-default background image, it suffers from many problems and inconveniences:

- Since the compiled schemas are looked up in `XDG_DATA_DIRS` on [first come, first served basis](https://gitlab.gnome.org/GNOME/glib/blob/193cc669199a79c6db55396ccc4a89b4d1e6b4a0/gio/gsettingsschema.c#L351-360), we need to make sure our overrides are first in the chain. This is only possible by [patching GLib](https://github.com/NixOS/nixpkgs/blob/cd29409a4594ce0fbe82e375ae921c1f6d41a7f6/pkgs/development/libraries/glib/schema-override-variable.patch).
- Passing the `NIX_GSETTINGS_OVERRIDES_DIR` environment variable to applications is fragile. It does not really work for things like display managers, resulting in issues like https://github.com/NixOS/nixpkgs/issues/42053
- It is easy to change a setting key in the user interface, breaking the overrides.
- Compiling overridden schemas requires packages with matching XML definitions.
- `extraGSettingsOverrides` option needs to be written in keyfile syntax, it would be much more convenient if we could use Nix syntax.

The goal of this issue is to attack the problem from the other side: modifying the backend.

#### Going through the backend
On Linux, the [dconf](https://wiki.gnome.org/Projects/dconf) backend is commonly used. It will select a profile pointing to a list of binary databases that are used for retrieving settings, see [its overview](https://developer.gnome.org/dconf/unstable/dconf-overview.html) for the gory details. Since the database is binary, the attrsets serialized into keyfiles will need to be compiled with [`dconf compile`](https://developer.gnome.org/dconf/unstable/dconf-tool.html)

Our [dconf module](https://github.com/NixOS/nixpkgs/blob/cd29409a4594ce0fbe82e375ae921c1f6d41a7f6/nixos/modules/programs/dconf.nix) can create profiles, which GDM module is incorrectly [taking advantage of](https://github.com/NixOS/nixpkgs/blob/cd29409a4594ce0fbe82e375ae921c1f6d41a7f6/nixos/modules/services/x11/display-managers/gdm.nix#L157-L160). In order to be able to configure application declaratively, we would also need to generate keyfiles and compile them to databases.

We probably do not want people to have to spell everything out

```
programs.dconf.profiles.user = pkgs.writeText "dconf-user-profile" ''
  user-db:user
  system-db:nixos
'';
programs.dconf.systemDatabases.nixos.system.proxy.http.host = "172.16.0.1";
```
It is not clear to me how should we handle locking – do we allow users to change the keys set through the module? Do we add lock control in the module?

#### Interesting links
- https://wiki.gnome.org/Projects/dconf/SystemAdministrators
- https://github.com/rycee/home-manager/blob/master/modules/misc/dconf.nix
- https://github.com/NixOS/nixpkgs/issues/42053#issuecomment-426320671

cc @worldofpeace @hedning

---
GitHub: https://github.com/NixOS/nixpkgs/issues/54150
