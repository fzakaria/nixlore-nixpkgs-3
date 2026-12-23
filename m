From: "lucasbclarke" <lucasbclarke@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: mousam: package broken
Date: Wed, 23 Dec 2026 19:47:13 +0000
Message-ID: <606118.c8006480040@nixpkgs.nixlore.dev>
In-Reply-To: <606118@nixpkgs.nixlore.dev>
References: <606118@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/606118#issuecomment-8006480040
X-GitHub-Login: lucasbclarke
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm glad that resetting the preferences resolved the original JSON decoding error.

I think the other issues you're having may be separate from the original problem.

Could you please let me know:

- Which Linux distribution and version are you using?
- How did you install Mousam (Flatpak, Snap, distribution package, etc.)?
- Which desktop environment are you using, and are you running Wayland or X11?

Could you also try launching Mousam from a terminal and check whether any errors appear when clicking the buttons that aren't working?

Regarding the `gsettings` command returning "No such schema", I encountered the same issue on my NixOS system. 
The schema wasn't in the standard GSettings search path, so I had to locate it manually and set `GSETTINGS_SCHEMA_DIR` to its directory, where the full path ended up being /nix/store/2v3bshyqz4b2l4wmdhr41cv2nzan7nfr-mousam-2.0.2/share/gsettings-schemas/mousam-2.0.2/glib-2.0/schemas/io.github.amit9838.mousam.gschema.xml.

Once you've found it, you can run the following command, replacing the path with the directory containing the schema:

```bash
GSETTINGS_SCHEMA_DIR="/path/to/schema/directory" gsettings get io.github.amit9838.mousam added-cities
```

Please also run:

```bash
GSETTINGS_SCHEMA_DIR="/path/to/schema/directory" dconf dump /io/github/amit9838/mousam/
```

This should allow us to inspect the settings in the same way I did on my installation.
