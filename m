From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ocrfeeder: init at 0.8.3
Date: Sat, 05 Dec 2020 12:15:46 +0000
Message-ID: <84939.rc536719341@nixpkgs.nixlore.dev>
In-Reply-To: <84939.rc533133172@nixpkgs.nixlore.dev>
References: <84939@nixpkgs.nixlore.dev> <84939.rc533133172@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/84939#discussion_r536719341
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/desktops/gnome-3/apps/ocrfeeder/default.nix b/pkgs/desktops/gnome-3/apps/ocrfeeder/default.nix
> @@ -0,0 +1,79 @@
> [...]
> +  preFixup = ''
> +    gappsWrapperArgs+=(--prefix PATH : "${enginesPath}")
> +  '';
> +
> +  passthru = {
> +    updateScript = gnome3.updateScript {
> +      packageName = "ocrfeeder";
> +      attrPath = "gnome3.ocrfeeder";

Done.
