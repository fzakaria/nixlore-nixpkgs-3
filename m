From: "sochotnicky" <sochotnicky@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: microsoft-identity-broker: interactive sign-in fails outside GNOME (no TLS backend for WebKit; blank page on Wayland)
Date: Mon, 14 Dec 2026 16:30:44 +0000
Message-ID: <602382.c7706157844@nixpkgs.nixlore.dev>
In-Reply-To: <602382@nixpkgs.nixlore.dev>
References: <602382@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/602382#issuecomment-7706157844
X-GitHub-Login: sochotnicky
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Until the package is fixed, this overlay wraps the broker:
```
    nixpkgs.overlays = [
      (final: prev: {
        microsoft-identity-broker = prev.microsoft-identity-broker.overrideAttrs (old: {
          nativeBuildInputs = (old.nativeBuildInputs or [ ]) ++ [ prev.makeWrapper ];
          postInstall = (old.postInstall or "") + ''
            wrapProgram $out/bin/microsoft-identity-broker \
              --set GDK_BACKEND x11 \
              --prefix GIO_EXTRA_MODULES : ${prev.glib-networking}/lib/gio/modules
          '';
        });
      })
    ];
```

After switching, stop any running user broker so D-Bus starts the wrapped one: `systemctl --user stop 'dbus-:1.2-com.microsoft.identity.broker1@*'`
