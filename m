From: "mickours" <mickours@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Firefox extension that uses native messaging does not work
Date: Tue, 25 Sep 2018 15:16:58 +0000
Message-ID: <47340@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/47340
X-GitHub-Login: mickours
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I tried for a long time now to make browserpass and gnome-extensions firefox plugins to work in NixOS without success. I find out that these two extensions are using the Native Messaging interface, that is used by Firefox to interact with local applications. So, looking at the Firefox debug console, I get this error:
```
No such native application com.dannyvankooten.browserpass
```
It seems that the extension manifest was not found.

I finally find out where it comes from, thanks to this issue #33748. This comment is giving the problem cause and the workaround:
https://github.com/NixOS/nixpkgs/issues/33748#issuecomment-356978749

Basically, the problem comes from Firefox looking for a path in `/usr/lib/` that does not exist in NixOS and the workaround is to create a link in the user's home with:
```
mkdir ~/.mozilla/native-messaging-hosts/
ln -s $(nix-build '<nixpkgs>' -A chrome-gnome-shell)/lib/mozilla/native-messaging-hosts/org.gnome.chrome_gnome_shell.json ~/.mozilla/native-messaging-hosts/
ln -s $(nix-build '<nixpkgs>' -A browserpass)/lib/mozilla/native-messaging-hosts/com.dannyvankooten.browserpass.json ~/.mozilla/native-messaging-hosts/
```
A [bug](https://bugzilla.mozilla.org/show_bug.cgi?id=1318461) was open in the Firefox side two years ago, but maybe a small patch would do the trick ;)

I'm opening a new issue because the previous one was too specific on browserpass and closed because of another issue with gpg that was fixed.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/47340
