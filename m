From: "Ptival" <Ptival@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Atom plugin cannot find shared libraries
Date: Thu, 01 Oct 2015 21:39:18 +0000
Message-ID: <10172@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/10172
X-GitHub-Login: Ptival
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I installed the atom package, and tried using the atom-typescript plugin that I installed through the executable (plugins are not packaged separately as far as I can tell).

Now the plugin is failing, and opening the Developer Console (Ctrl+Shift+I), it seems that it fails at opening libgtk-x11-2.0.so.0:

CHILD ERR STDERR /nix/store/f8b67[...]7p-atom-1.0.4/share/atom/atom: error while loading shared libraries: libgtk-x11-2.0.so.0: cannot open shared object files: No such file or directory

The rest of the editor works fine.

Looking at
https://github.com/NixOS/nixpkgs/blob/master/pkgs/applications/editors/atom/default.nix
it seems like the proper path for the lib is there `${atomEnv}/lib`.

I am not familiar with how plugins run so I'm not sure what else to add to this report.

System: NixOS 15.09

Steps to reproduce:
    $ nix-env -i atom
    $ apm install atom-typescript
    $ atom
Within atom, you can do Edit > Preferences > Packages to see the atom-typescript package. Whenever you enable it, the console (Ctrl+Shift+I) will complain about the shared library.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/10172
