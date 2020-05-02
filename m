From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gnomeExtensions.gtile: init at 34
Date: Sat, 02 May 2020 23:31:22 +0000
Message-ID: <86451.rc419021275@nixpkgs.nixlore.dev>
In-Reply-To: <86451.rc419019540@nixpkgs.nixlore.dev>
References: <86451@nixpkgs.nixlore.dev> <86451.rc419019540@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/86451#discussion_r419021275
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/desktops/gnome-3/extensions/gtile/default.nix b/pkgs/desktops/gnome-3/extensions/gtile/default.nix
> @@ -0,0 +1,34 @@
> [...]
> +
> +  nativeBuildInputs = [ glib ];
> +
> +  installPhase = ''
> +    mkdir -p $out/share/gnome-shell/extensions/$uuid
> +    cp -r * $out/share/gnome-shell/extensions/$uuid
> +
> +    schemadir=${glib.makeSchemaPath "$out" "${pname}-${version}"}

Yeah, I do not think the schemas of extensions are expected to be seen in dconf editor. And I am still not sure if dconf-editor is even compatible with Nix (since it relies on global data like `sessionPath`).
