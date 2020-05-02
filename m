From: "pbogdan" <pbogdan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gnomeExtensions.gtile: init at 34
Date: Sat, 02 May 2020 14:23:38 +0000
Message-ID: <86451.rc418964753@nixpkgs.nixlore.dev>
In-Reply-To: <86451.rc418962240@nixpkgs.nixlore.dev>
References: <86451@nixpkgs.nixlore.dev> <86451.rc418962240@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/86451#discussion_r418964753
X-GitHub-Login: pbogdan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/desktops/gnome-3/extensions/gtile/default.nix b/pkgs/desktops/gnome-3/extensions/gtile/default.nix
> @@ -0,0 +1,33 @@
> [...]
> +    cp -r * $out/share/gnome-shell/extensions/$uuid
> +
> +    schemadir=${glib.makeSchemaPath "$out" "${pname}-${version}"}
> +    mkdir -p $schemadir
> +    cp -r $out/share/gnome-shell/extensions/$uuid/schemas/* $schemadir
> +  '';
> +
> +  meta = with stdenv.lib; {

Here is a fairly recent example: https://github.com/NixOS/nixpkgs/commit/32341633786403a48138df03f6b8ebc2938366c0

Ideally this PR would then consist of two commits:

- `maintainers: add firmero`
- `gnomeExtensions.gtile: init at 34`

where the second commit can reference the newly added maintainers' entry in the meta attributes like so:

```
meta = with stdenv.lib; {
  ... # other attributes
  maintainers = [ maintainers.firmero ];
};
```
