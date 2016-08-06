From: "khumba" <khumba@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: IBus input methods having no effect in GTK2
Date: Sat, 06 Aug 2016 20:27:14 +0000
Message-ID: <11558.c238047136@nixpkgs.nixlore.dev>
In-Reply-To: <11558@nixpkgs.nixlore.dev>
References: <11558@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/11558#issuecomment-238047136
X-GitHub-Login: khumba
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have the same IBus configuration in my system config.  I have the following in my .xinitrc before starting Openbox:

```
export XMODIFIERS="@im=ibus"
export GTK_IM_MODULE="ibus"
export QT_IM_MODULE="ibus"
```

Emacs (GTK2), urxvt (no toolkit), Tagainijisho (Qt) all recognize the current input method; Firefox (GTK2), Chromium (GTK2), Terminator (GTK2), gedit (GTK3) don't.  But I get:

```
$ nix-store -qR $(readlink -f $(type -p $PKG)) | grep -e -glib-
/nix/store/r22zqk5frxb7ysp163gvh90vl9mp5s2f-glib-2.46.2
```

for all of the above packages, and I don't see the "GLib too old" messages.  On NixOS, release-16.03.
