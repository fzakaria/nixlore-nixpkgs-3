From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/dconf: Allow creating custom databases
Date: Thu, 09 Jan 2020 05:15:54 +0000
Message-ID: <54150.c572391561@nixpkgs.nixlore.dev>
In-Reply-To: <54150@nixpkgs.nixlore.dev>
References: <54150@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/54150#issuecomment-572391561
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yet [another issue](https://discourse.nixos.org/t/firefox-crashes-when-opening-a-file-dialog-in-pantheon/5323/4) caused by `NIX_GSETTINGS_OVERRIDES_DIR`: When the overrides use older version of GTK schemas, it will crash newer GTK applications that require the new `show-type-column` key.

In the light of this and other issues like `NIX_GSETTINGS_OVERRIDES_DIR` not being composable (#64611), I would like to implement this even without the locks as an internal option subject to change and drop the gsettings overrides use in NixOS modules in favour of that. Until we decide the new options are stable, the `extraGSettingsOverrides` would still work but warn user about the issues and suggest to use either the internal option (subject to change) or home-manager.

I would like to base the new options on top of https://github.com/NixOS/rfcs/pull/42 but its custom writer story needs to be improved first in order to allow us to implement the full support for [`GVariant`-type system](https://developer.gnome.org/glib/stable/glib-GVariantType.html#glib-GVariantType.description) the dconf’s gvdb format uses.

I think the locks could be implemented on NixOS module level using something like `mkLocked = content: { _type = "annotation:dconf-locked"; inherit content; };` and  similarly for the types not supported by Nix `mkTuple = values: { _type = "gvariant:tuple"; inherit content; };`. Not sure if NixOS module system allows custom (how do you even call these?) fragment types. cc @Infinisil
