From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: gnome-shell-extensions-3.28 are broken on unstable
Date: Tue, 03 Apr 2018 11:40:49 +0000
Message-ID: <38377.c378220574@nixpkgs.nixlore.dev>
In-Reply-To: <38377@nixpkgs.nixlore.dev>
References: <38377@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/38377#issuecomment-378220574
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The `user-theme` extension works for me when I manually change the directory structure to:

```
result
└── share
   └── gnome-shell
      └── extensions
         ├── alternate-tab@gnome-shell-extensions.gcampax.github.com
         │  ├── convenience.js
         │  ├── extension.js
         │  ├── metadata.json
         │  ├── prefs.js
         │  └── stylesheet.css
         ├── apps-menu@gnome-shell-extensions.gcampax.github.com
         │  ├── convenience.js
         │  ├── extension.js
         │  ├── metadata.json
         │  └── stylesheet.css
         ├── auto-move-windows@gnome-shell-extensions.gcampax.github.com
         │  ├── convenience.js
         │  ├── extension.js
         │  ├── metadata.json
         │  ├── prefs.js
         │  ├── schemas
         │  │  ├── gschemas.compiled
         │  │  └── org.gnome.shell.extensions.auto-move-windows.gschema.xml
         │  └── stylesheet.css
         ├── drive-menu@gnome-shell-extensions.gcampax.github.com
         │  ├── convenience.js
         │  ├── extension.js
         │  ├── metadata.json
         │  └── stylesheet.css
         ├── example@gnome-shell-extensions.gcampax.github.com
         │  ├── convenience.js
         │  ├── extension.js
         │  ├── metadata.json
         │  ├── prefs.js
         │  ├── schemas
         │  │  ├── gschemas.compiled
         │  │  └── org.gnome.shell.extensions.example.gschema.xml
         │  └── stylesheet.css
         ├── launch-new-instance@gnome-shell-extensions.gcampax.github.com
         │  ├── convenience.js
         │  ├── extension.js
         │  ├── metadata.json
         │  └── stylesheet.css
         ├── native-window-placement@gnome-shell-extensions.gcampax.github.com
         │  ├── convenience.js
         │  ├── extension.js
         │  ├── metadata.json
         │  ├── schemas
         │  │  ├── gschemas.compiled
         │  │  └── org.gnome.shell.extensions.native-window-placement.gschema.xml
         │  └── stylesheet.css
         ├── places-menu@gnome-shell-extensions.gcampax.github.com
         │  ├── convenience.js
         │  ├── extension.js
         │  ├── metadata.json
         │  ├── placeDisplay.js
         │  └── stylesheet.css
         ├── screenshot-window-sizer@gnome-shell-extensions.gcampax.github.com
         │  ├── convenience.js
         │  ├── extension.js
         │  ├── metadata.json
         │  ├── schemas
         │  │  ├── gschemas.compiled
         │  │  └── org.gnome.shell.extensions.screenshot-window-sizer.gschema.xml
         │  └── stylesheet.css
         ├── user-theme@gnome-shell-extensions.gcampax.github.com
         │  ├── convenience.js
         │  ├── extension.js
         │  ├── metadata.json
         │  ├── schemas
         │  │  ├── gschemas.compiled
         │  │  └── org.gnome.shell.extensions.user-theme.gschema.xml
         │  └── stylesheet.css
         ├── window-list@gnome-shell-extensions.gcampax.github.com
         │  ├── convenience.js
         │  ├── extension.js
         │  ├── metadata.json
         │  ├── prefs.js
         │  ├── schemas
         │  │  ├── gschemas.compiled
         │  │  └── org.gnome.shell.extensions.window-list.gschema.xml
         │  └── stylesheet.css
         ├── windowsNavigator@gnome-shell-extensions.gcampax.github.com
         │  ├── convenience.js
         │  ├── extension.js
         │  ├── metadata.json
         │  └── stylesheet.css
         └── workspace-indicator@gnome-shell-extensions.gcampax.github.com
            ├── convenience.js
            ├── extension.js
            ├── metadata.json
            ├── prefs.js
            └── stylesheet.css
```

As for the `apps-menu`, I removed `gnome-menus` from `gnome-shell` dependencies so that might explain this failure. The extension should probably be fixed like #36410.
