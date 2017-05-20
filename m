From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] mikutter: new package
Date: Sat, 20 May 2017 11:26:52 +0000
Message-ID: <25852.rc117607727@nixpkgs.nixlore.dev>
In-Reply-To: <25852.patch.34b0bacc4ddb@nixpkgs.nixlore.dev>
References: <25852@nixpkgs.nixlore.dev> <25852.patch.34b0bacc4ddb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/25852#discussion_r117607727
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/instant-messengers/mikutter/default.nix b/pkgs/applications/networking/instant-messengers/mikutter/default.nix
> @@ -48,17 +32,27 @@ stdenv.mkDerivation rec {
> [...]
> -      --prefix PATH : "${ruby}/bin:${alsaUtils}/bin:${libnotify}/bin" \
> -      --prefix GEM_HOME : "${env}/${env.ruby.gemPath}" \
> -      --prefix GI_TYPELIB_PATH : "$GI_TYPELIB_PATH" \
> +    mkdir $out/bin/
> +    # hack wrapGAppsHook wants a file not a symlink
> +    mv $out/mikutter.rb $out/bin/mikutter
> +
> +    gappsWrapperArgs+=(

Using `wrapGAppsHook` is always a good idea, as it fixes a number of other things.
