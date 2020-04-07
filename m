From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: AccountService reports incorrect info
Date: Tue, 07 Apr 2020 17:27:19 +0000
Message-ID: <84634@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/84634
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```ShellSession
$ nix-shell -p gobject-introspection -p accountsservice -p gjs --run "gjs -c \"print(imports.gi.GLib.get_user_name()); let u = imports.gi.AccountsService.UserManager.get_default().get_user(imports.gi.GLib.get_user_name()); print(imports.gi.GLib.get_user_name()); print(u.is_local_account()); print(u.is_system_account())\""
jtojnar
jtojnar
false
true
```
I am local non-system user, though.

Even more curiously, in GNOME Shell’s looking glass (press `alt`-`F2` and then enter `lg`), the values are correct:
```ShellSession
>>> u = imports.gi.AccountsService.UserManager.get_default().get_user(imports.gi.GLib.get_user_name())
r(0) = u.is_local_account()); print(u.is_system_account()
>>> u.get_real_name()
r(1) = jtojnar
>>> u.is_local_account()
r(2) = true
>>> u.is_system_account()
r(3) = false
```
> @worldofpeace
> I believe multi user setups and logging and logging out is kinda broken in gnome. And similarly, since we updated to 3.36.0 pantheon's logout has had similar issues #95658. Though I'm not actually sure that is related since I haven't had time to look into the issue. (I don't use a multi user system or log out frequently to notice these things.)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/84634
