From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/16] libnma: init at 1.8.28
Date: Tue, 17 Mar 2020 00:09:30 +0000
Message-ID: <82699.rc393377657@nixpkgs.nixlore.dev>
In-Reply-To: <82699.rc392755811@nixpkgs.nixlore.dev>
References: <82699@nixpkgs.nixlore.dev> <82699.rc392755811@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/82699#discussion_r393377657
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/network-manager/libnma/default.nix b/pkgs/tools/networking/network-manager/libnma/default.nix
> @@ -0,0 +1,79 @@
> [...]
> +  postPatch = ''
> +    substituteInPlace src/nma-ws/nma-eap.c --subst-var-by NM_APPLET_GSETTINGS ${glib.makeSchemaPath "$lib" "${pname}-${version}"}
> +  '';
> +
> +  passthru = {
> +    updateScript = gnome3.updateScript {
> +      packageName = pname;
> +      attrPath = "networkmanagerapplet";

This should still be removed.
