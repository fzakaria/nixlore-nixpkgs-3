From: "polyrod" <polyrod@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: sakura: GLib-GIO-ERROR
Date: Thu, 05 Jan 2017 23:30:47 +0000
Message-ID: <21698@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/21698
X-GitHub-Login: polyrod
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description
sakura terminal emulator terminates when trying to change color by context menu with
following error:

GLib-GIO-ERROR **: No GSettings schemas are installed on the system
[1]    9932 trace trap  sakura



### Steps to reproduce

run sakura, right click to popup context menu : options -> select colors -> (click on color field to open color chooser) 


## Technical details
Here is a thread that discusses the issue.

http://stackoverflow.com/questions/28953925/glib-gio-error-no-gsettings-schemas-are-installed-on-the-system

it seems that the color-chooser gui description is missing that is needed by sakura.
sakura/default.nix should include gsettings as runtime dependency.

actually it has gtk3 package as dependency which provides those schemata,
however it obvious doesn't look in the right path.

this kind of error got fixed for  https://github.com/NixOS/nixpkgs/search?utf8=%E2%9C%93&q=org.gtk.Settings.FileChooser


  
* System: (17.03pre98008.59dbcef (Gorilla))
* Nix version: (nix-env (Nix) 1.11.4)
* Nixpkgs version: ("17.03pre98008.59dbcef")

---
GitHub: https://github.com/NixOS/nixpkgs/issues/21698
