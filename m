From: "8573" <8573@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: GVim built against GTK 3 can't find icons
Date: Tue, 07 Aug 2018 21:39:46 +0000
Message-ID: <44580.c411211663@nixpkgs.nixlore.dev>
In-Reply-To: <44580@nixpkgs.nixlore.dev>
References: <44580@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/44580#issuecomment-411211663
X-GitHub-Login: 8573
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Yes, adding `gnome3.dconf` to `services.dbus.packages` is another thing you need to do [...]

I've done so, and also set `programs.dconf.enable = true`, and rebooted, and the file-chooser dialogue now works without warnings. Thanks.

Would it make sense for `programs.dconf` itself to add `gnome3.dconf` to `services.dbus.packages`?

> Or maybe this could go to wiki – if I recall correctly, some of the errors from above are already listed there.

Is there a wiki still? I thought it was shut down.

> Though I would expect wrapGAppsHook to take care of that.

Ah, indeed it does; I had forgotten to test that.
