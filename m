From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Gnome shell 3.36.1
Date: Fri, 10 Apr 2020 10:07:09 +0000
Message-ID: <84792.c611969384@nixpkgs.nixlore.dev>
In-Reply-To: <84792@nixpkgs.nixlore.dev>
References: <84792@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/84792#issuecomment-611969384
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I was seeing
```
(gnome-shell-extension-prefs:27699): Gjs-WARNING **: 10:15:31.722: JS ERROR: Gio.DBusError: Error calling StartServiceByName for org.gnome.Shell.Extensions: Process org.gnome.Shell.Extensions exited with status 1
_injectToMethod/klass[method]@resource:///org/gnome/gjs/modules/core/overrides/Gio.js:290:25
_makeProxyWrapper/<@resource:///org/gnome/gjs/modules/core/overrides/Gio.js:267:17
vfunc_startup@resource:///org/gnome/Extensions/js/main.js:69:28
main@resource:///org/gnome/Extensions/js/main.js:499:23
run@resource:///org/gnome/gjs/modules/script/package.js:222:19
start@resource:///org/gnome/gjs/modules/script/package.js:206:5
@/nix/store/s5yirnjfa4mncn9ds4a4iplraj7nyxvl-gnome-shell-3.36.1/share/gnome-shell/org.gnome.Extensions:1:17

Gjs-Message: 10:15:31.722: JS WARNING: [resource:///org/gnome/Extensions/js/main.js 51]: reference to undefined property "_shellProxy"

(gnome-shell-extension-prefs:27699): Gjs-WARNING **: 10:15:31.722: JS ERROR: TypeError: this._shellProxy is undefined
vfunc_activate@resource:///org/gnome/Extensions/js/main.js:51:9
main@resource:///org/gnome/Extensions/js/main.js:499:23
run@resource:///org/gnome/gjs/modules/script/package.js:222:19
start@resource:///org/gnome/gjs/modules/script/package.js:206:5
@/nix/store/s5yirnjfa4mncn9ds4a4iplraj7nyxvl-gnome-shell-3.36.1/share/gnome-shell/org.gnome.Extensions:1:17
```
how did you deduce the missing typelib from that?

Weirdly `$out/share/dbus-1/services/org.gnome.Extensions.service` goes through bin/ which is wrapped. **Edit:** Oh, there is also `$out/share/dbus-1/services/org.gnome.Shell.Extensions.service` (?!), we probably need to give it gnome-characters treatment.

GTK would not be enough since it depends on pango and other typelibs.
