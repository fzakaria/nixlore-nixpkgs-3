From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/16] libnma: init at 1.8.28
Date: Mon, 16 Mar 2020 02:23:03 +0000
Message-ID: <82699.rc392755635@nixpkgs.nixlore.dev>
In-Reply-To: <82699.patch.2b77be7cd7c8@nixpkgs.nixlore.dev>
References: <82699@nixpkgs.nixlore.dev> <82699.patch.2b77be7cd7c8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/82699#discussion_r392755635
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/network-manager/libnma/default.nix b/pkgs/tools/networking/network-manager/libnma/default.nix
> @@ -0,0 +1,79 @@
> [...]
> +    mobile-broadband-provider-info
> +  ] ++ stdenv.lib.optionals withGnome [ gcr ]; # advanced certificate chooser
> +
> +  # Needed for wingpanel-indicator-network and switchboard-plug-network
> +  patches = [ ./hardcode-gsettings.patch ];
> +
> +  postPatch = ''
> +    substituteInPlace src/nma-ws/nma-eap.c --subst-var-by NM_APPLET_GSETTINGS ${glib.makeSchemaPath "$lib" "${pname}-${version}"}

```suggestion
    substituteInPlace src/nma-ws/nma-eap.c --subst-var-by NM_APPLET_GSETTINGS ${glib.makeSchemaPath "$out" "${pname}-${version}"}
```
