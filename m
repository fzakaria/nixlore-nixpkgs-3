From: "johnramsden" <johnramsden@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Cannot create glib schema
Date: Sun, 18 Jun 2017 22:03:26 +0000
Message-ID: <26702@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/26702
X-GitHub-Login: johnramsden
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

I'm attempting to [package the on-screen keyboard 'onboard'](https://github.com/NixOS/nixpkgs/pull/24986) and I've run into a few problems with glib schemas.

### Steps to reproduce

From what I can find on other packages I looked through, the right way to install a glib schema is to run: 

```
${glib.dev}/bin/glib-compile-schemas $out/share/glib-2.0/schemas 
```

For some reason in my package whenever I attempt to move my schema to that location and run the command, it doesn't seem to work and the `$out/share/glib-2.0` folder is empty.

```
    postInstall = ''
      mkdir -p $out/share/glib-2.0/schemas/ $out/lib/girepository-1.0
      cp onboard-default-settings.gschema.override.example $out/share/glib-2.0/schemas/10_onboard-default-settings.gschema.override
      ${glib.dev}/bin/glib-compile-schemas $out/share/glib-2.0/schemas
      '';
```

Even the schemas folder I created is gone. I've tried creating the directory in different sections of the package build and nothing seems to work. Is there a reason this directory would be getting deleted? And am I running the schema command correctly?

## Technical details

* System: (NixOS: `17.03.1298.5bafc71b61 (Gorilla))
* Nix version: (nix-env (Nix) 1.11.9)
* Nixpkgs version: ("17.03.1298.5bafc71b61")
* Sandboxing enabled: (Yes)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/26702
