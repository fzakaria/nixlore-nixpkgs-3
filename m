From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] fprintd, libfprint : update to 1.90.1
Date: Sun, 17 May 2020 16:52:20 +0000
Message-ID: <75435.rc426281815@nixpkgs.nixlore.dev>
In-Reply-To: <75435.patch.131a28e9f2e5@nixpkgs.nixlore.dev>
References: <75435@nixpkgs.nixlore.dev> <75435.patch.131a28e9f2e5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/75435#discussion_r426281815
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/security/fprintd/default.nix b/pkgs/tools/security/fprintd/default.nix
> @@ -1,42 +1,70 @@
> [...]
> +    perl
> +    gettext
> +    libpam-wrapper
> +    pythonPath
> +    gtk-doc
> +    libxslt
> +    docbook-xsl-nons
> +    docbook_xml_dtd_412

Maybe also `dbus # for dtd`:

```
/build/source/build/src/net.reactivated.Fprint.Manager.xml:5: warning: failed to load external entity "http://www.freedesktop.org/standards/dbus/1.0/introspect.dtd"
]>
  ^
```

But not sure if this one will be picked up automatically.
