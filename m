From: "jameysharp" <jameysharp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] native host connector for gnome extensions: init at 7d99523e90805cb65027cc2f5f1191a957dcf276
Date: Tue, 18 Jul 2017 06:45:35 +0000
Message-ID: <24283.c315973249@nixpkgs.nixlore.dev>
In-Reply-To: <24283@nixpkgs.nixlore.dev>
References: <24283@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/24283#issuecomment-315973249
X-GitHub-Login: jameysharp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Shouldn't this use `-DCMAKE_INSTALL_PREFIX=$out` instead of `$out/usr`? If you do, then (to answer @teh's question) I believe this package will work when listed in the system-wide `configuration.nix` in the `services.dbus.packages` setting. It isn't immediately obvious to me that there's any way to use it with `nix-env`, at least from what I can find of the current DBus packaging in nixpkgs.

In fact, if you add `cmake` to `buildInputs`, then that prefix is the default and the whole `preConfigure` block can be replaced with:

```
 cmakeFlags = "-DBUILD_EXTENSION=OFF";
 postConfigure = ''
 substituteInPlace cmake_install.cmake --replace "/etc" "$out/etc"
 '';
```

After doing that, I also had to remove the two `rm` calls from `postInstall`. I can't figure out why they started failing, but I also don't see what good they were doing.

I don't think the version of this package that's currently on master works as-is, but I think the above fixes should get it close.
