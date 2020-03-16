From: "hedning" <hedning@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/16] libnma: init at 1.8.28
Date: Mon, 16 Mar 2020 16:10:20 +0000
Message-ID: <82699.rc393139454@nixpkgs.nixlore.dev>
In-Reply-To: <82699.rc393069185@nixpkgs.nixlore.dev>
References: <82699@nixpkgs.nixlore.dev> <82699.rc393069185@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/82699#discussion_r393139454
X-GitHub-Login: hedning
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/network-manager/libnma/default.nix b/pkgs/tools/networking/network-manager/libnma/default.nix
> @@ -0,0 +1,88 @@
> [...]
> +    gcr
> +  ];
> +
> +  # Needed for wingpanel-indicator-network and switchboard-plug-network
> +  patches = [
> +      (substituteAll {
> +        src = ./hardcode-gsettings.patch;
> +        nm_applet_gsettings = glib.makeSchemaPath "$out" "${pname}-${version}";

ah, duh. And placeholders still doesn't work in substituteAll right.
