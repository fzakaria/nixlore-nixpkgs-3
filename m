From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nautilus use incorrect file associations
Date: Sun, 28 Jan 2018 08:31:35 +0000
Message-ID: <34349@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/34349
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description
I installed nautilus via nix-env -iA nautilus, mostly because I don't like having such big software in my configuration.nix.
Nautilus doesn't seem to respect at all my mime type configuration and basically the last application I setup as default is used for all filetypes.
This has happened for as long as I remember (=months). I do have a $HOME/.config/mimeapps.list available. 
My window manager is i3 so I might miss some gnome services. I tried asking on #gnome to no avail.

### Steps to reproduce
1/ nix-env -iA nautilus
2/ start nautilus
3/ Right lick on a file to see what's the default associated program (there is a good chance filetype association would be wrong)
4/ fix the associated program. For instance for an html file I right click on it -> "Properties" -> "Open with" -> set firefox as default 
5/ then open a file which is not an html one, it will open with firefox 


## Technical details

 - system: `"x86_64-linux"`
 - host os: `Linux 4.14.13, NixOS, 18.03.git.a4f433c (Impala)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 1.11.16`
 - channels(root): `"nixos-17.09.2378.af7e47921c4"`
 - channels(teto): `"nixos-18.03pre121925.3eccd0b11d1"`
 - nixpkgs: `/home/teto/nixpkgs`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/34349
