From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/18] cc-wrapper, bintools-wrapper: Remove now unneeded `set {+,-}u`
Date: Thu, 07 Nov 2019 23:04:33 +0000
Message-ID: <72812.rc343920502@nixpkgs.nixlore.dev>
In-Reply-To: <72812.patch.b78e84097fab@nixpkgs.nixlore.dev>
References: <72812@nixpkgs.nixlore.dev> <72812.patch.b78e84097fab@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/72812#discussion_r343920502
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/gdk-pixbuf/setup-hook.sh b/pkgs/development/libraries/gdk-pixbuf/setup-hook.sh
> @@ -2,9 +2,9 @@ findGdkPixbufLoaders() {
> [...]
>  	# choose the longest loaders.cache
>  	local loadersCache="$1/lib/gdk-pixbuf-2.0/2.10.0/loaders.cache"
> -	if [ -f "$loadersCache" ]; then
> -		if [ -f "$GDK_PIXBUF_MODULE_FILE" ]; then
> -			if [ $(cat "$loadersCache"|wc -l) -gt $(cat "$GDK_PIXBUF_MODULE_FILE"|wc -l) ]; then
> +	if [[ -f "$loadersCache" ]]; then
> +		if [[ -f "${GDK_PIXBUF_MODULE_FILE-}" ]]; then
> +			if [[ "$(cat "$loadersCache" | wc -l)" < "$(cat "$GDK_PIXBUF_MODULE_FILE" | wc -l)" ]]; then

Should not this rather be `>`
