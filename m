From: "hedning" <hedning@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Install gsettings schemas
Date: Wed, 16 Jan 2019 19:06:40 +0000
Message-ID: <54082@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/54082
X-GitHub-Login: hedning
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

We currently rely fully on wrappers to provide access to gsettings schemas. It's however often useful for various applications to have global access to the schemas of installed software. Eg. gnome-control-center uses this to provide its keybind page. There's also some plugins that can get picked up from the environment, but will then lack the required schemas. `dconf-editor` becomes a lot better, 

Cons? It will be somewhat easier to not notice if something is missing a wrapper, though realistically when making new derivations they'll be run without being installed through `systemPackages`.

I suggest we do this in `programs.dconf`.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/54082
