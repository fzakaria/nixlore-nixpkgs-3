From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nautilus use incorrect file associations
Date: Sun, 28 Jan 2018 14:40:58 +0000
Message-ID: <34349.c361067902@nixpkgs.nixlore.dev>
In-Reply-To: <34349@nixpkgs.nixlore.dev>
References: <34349@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/34349#issuecomment-361067902
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

my $XDG_CONFIG_HOME/mimeapps.list
```
[Default Applications]
video/x-matroska=mpv.desktop
video/mp4=mpv.desktop
text/csv=sublime_text.desktop
video/x-msvideo=mpv.desktop
application/x-matroska=mpv.desktop
text/x-csrc=gedit.desktop
text/x-chdr=sublime_text.desktop
text/html=firefox.desktop
x-scheme-handler/http=firefox.desktop
x-scheme-handler/https=firefox.desktop
x-scheme-handler/ftp=firefox.desktop
x-scheme-handler/chrome=firefox.desktop
application/x-extension-htm=firefox.desktop
application/x-extension-html=firefox.desktop
application/x-extension-shtml=firefox.desktop
application/xhtml+xml=firefox.desktop
application/x-extension-xhtml=firefox.desktop
application/x-extension-xht=firefox.desktop
application/pdf=zathura.desktop
image/png=sxiv.desktop
text/plain=sublime.desktop

[Added Associations]
video/x-matroska=vlc.desktop;mpv.desktop;
video/mp4=vlc.desktop;mpv.desktop;userapp-mpv-DXOVBY.desktop;
text/csv=sublime_text.desktop;
video/x-msvideo=mpv.desktop;
application/x-matroska=mpv.desktop;
text/x-csrc=gedit.desktop;
text/x-patch=sublime_text.desktop;
text/x-chdr=sublime_text.desktop;
application/binary=sublime_text.desktop;
text/x-rockspec=sublime_text.desktop;

```
but nautilus doesn't seem to follow that file. If I run $ xdg-open todo.png, it loads (correctly) sxiv (an image viewer). If I open the same file from nautilus, it opens sublime text (fun fact: sublime text can actually render images :/). 
Btw, I don't have the `gio` binary. Maybe that's the reson why natuilus acts so randomly ?
