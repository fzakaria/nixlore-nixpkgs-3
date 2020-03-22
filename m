From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] Gnome 3.36
Date: Sun, 22 Mar 2020 04:43:05 +0000
Message-ID: <81626.c602147213@nixpkgs.nixlore.dev>
In-Reply-To: <81626@nixpkgs.nixlore.dev>
References: <81626@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/81626#issuecomment-602147213
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I also saw the missing Log out menu item but it resolved itself after restart.

Weirdly, AccountsService claims I have non-local system account:

```ShellSession
$ nix-shell -p gobject-introspection -p accountsservice -p 'python3.withPackages (p: with p; [pygobject3])' --run "python3 -c \"import gi; from gi.repository import AccountsService, GLib; u = AccountsService.UserManager.get_default().get_user(GLib.get_user_name()); print(u.is_local_account()); print(u.is_system_account())\""
-c:1: PyGIWarning: AccountsService was imported without specifying a version first. Use gi.require_version('AccountsService', '1.0') before import to ensure that the right version gets loaded.
False
True
```

but I have local non-system one.

But even then, GNOME Shell should not mind:

https://gitlab.gnome.org/GNOME/gnome-shell/-/blob/eb3c857f23a60619a8728141bd884014ca694b8c/js/misc/systemActions.js#L383

**Edit:** Looks like the Python bindings are lying. Trying the same inside looking glass returns the correct values (I have local and non-system account) and Shell hides the menu item by design on single user machines.

So the bug is that the menu item actually is not hidden on startup and after Shell restart. You can run `imports.misc.systemActions.getDefault()._updateLogout()` in the looking glass to fix that. Perhaps the function is accidentally not getting called in those cases but only after unlocking screen.

**Edit 2:** It is not just Python but all the introspection bindings:

```ShellSession
$ nix-shell -p gobject-introspection -p accountsservice -p gjs --run "gjs -c \"let u = imports.gi.AccountsService.UserManager.get_default().get_user(imports.gi.GLib.get_user_name()); print(u.is_local_account()); print(u.is_system_account())\""
false
true
```

Not sure how it gets the correct value inside looking glass.
