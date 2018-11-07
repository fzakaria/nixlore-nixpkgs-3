From: "davidak" <davidak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] pantheon: init at 5.0
Date: Wed, 07 Nov 2018 08:09:51 +0000
Message-ID: <48637.c436538923@nixpkgs.nixlore.dev>
In-Reply-To: <48637@nixpkgs.nixlore.dev>
References: <48637@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48637#issuecomment-436538923
X-GitHub-Login: davidak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

>The gsettings override makes it Gtk+ so maybe check if it's set to that, and look at the debug output too.

The preferences say: Default

The log say:

```
Nov 07 08:56:02 imac .gala-wrapped[1754]: g_object_notify: object class 'UpClient' has no property named 'g-name-owner'
Nov 07 08:56:02 imac .gala-wrapped[1754]: g_object_notify: object class 'UpClient' has no property named 'g-name-owner'
Nov 07 08:56:02 imac .gala-wrapped[1754]: g_object_notify: object class 'UpClient' has no property named 'g-name-owner'
Nov 07 08:56:02 imac .gala-wrapped[1754]: g_object_notify: object class 'UpClient' has no property named 'g-name-owner'
Nov 07 08:56:28 imac .gala-wrapped[1754]: Preferences.vala:192: '/run/current-system/sw/share/themes/elementary/plank/dock.theme' is read-only!
Nov 07 08:56:33 imac .gala-wrapped[1754]: Theme.vala:450: Matte not found, falling back to Default.
Nov 07 08:56:33 imac .gala-wrapped[1754]: Theme.vala:465: /nix/store/bgxijk00yhj9ix908ja2z1863c53n4i2-gala-2018-10-25/share/plank/themes/Default is n
ot a folder fallback to the built-in defaults!
Nov 07 08:56:36 imac .gala-wrapped[1754]: Theme.vala:450: Transparent not found, falling back to Default.
Nov 07 08:56:36 imac .gala-wrapped[1754]: Theme.vala:465: /nix/store/bgxijk00yhj9ix908ja2z1863c53n4i2-gala-2018-10-25/share/plank/themes/Default is n
ot a folder fallback to the built-in defaults!
Nov 07 08:56:38 imac .gala-wrapped[1754]: Preferences.vala:192: '/run/current-system/sw/share/themes/elementary/plank/dock.theme' is read-only!
Nov 07 08:56:39 imac .gala-wrapped[1754]: Theme.vala:465: /nix/store/bgxijk00yhj9ix908ja2z1863c53n4i2-gala-2018-10-25/share/plank/themes/Default is not a folder fallback to the built-in defaults!
```
See here the full log after the first boot: https://gist.github.com/davidak/3d0c574bd5c847ada267e0d624d1fb27

Another great feature would be to have the same default apps in the dock as elementary OS.
