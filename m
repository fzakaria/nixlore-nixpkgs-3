From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ripcord: init at 0.4.23
Date: Thu, 05 Mar 2020 18:12:01 +0000
Message-ID: <80402.c595370656@nixpkgs.nixlore.dev>
In-Reply-To: <80402@nixpkgs.nixlore.dev>
References: <80402@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/80402#issuecomment-595370656
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I can connect to discord but i've no keyboard input.
> 
> ```
> xkbcommon: ERROR: failed to add default include path /usr/share/X11/xkb
> Qt: Failed to create XKB context!
> Use QT_XKB_CONFIG_ROOT environmental variable to provide an additional search path, add ':' as separator to provide several search paths and/or make sure that XKB configuration data directory contains recent enough contents, to update please see http://cgit.freedesktop.org/xkeyboard-config/ .
> Failed to load localization for locale: QLocale(French, Latin, France)
> Directory: /nix/store/y1ryag5nabfvih9wiskbmqfkchhx1jx0-ripcord-0.4.23/translations
> "No carrier"
> qt.network.ssl: QSslSocket: cannot resolve SSL_set_alpn_protos
> qt.network.ssl: QSslSocket: cannot resolve SSL_CTX_set_alpn_select_cb
> qt.network.ssl: QSslSocket: cannot resolve SSL_get0_alpn_selected
> ```

Part of that can be fixed with
```
 --set QT_XKB_CONFIG_ROOT "${xorg.xkeyboardconfig}/share/X11/xkb"
```

in the wrapper.
