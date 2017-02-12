From: "ttuegel" <ttuegel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [WIP] clementine-qt5: init at 1.3.1 - call for testers
Date: Sun, 12 Feb 2017 16:05:56 +0000
Message-ID: <22366.rc100696364@nixpkgs.nixlore.dev>
In-Reply-To: <22366.r21410730@nixpkgs.nixlore.dev>
References: <22366@nixpkgs.nixlore.dev> <22366.r21410730@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/22366#discussion_r100696364
X-GitHub-Login: ttuegel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/clementine/qt5.nix b/pkgs/applications/audio/clementine/qt5.nix
> @@ -0,0 +1,139 @@
> [...]
> +}
> +''
> +  mkdir -p $out/bin
> +  makeWrapper "$free/bin/${exeName}" "$out/bin/${exeName}" \
> +      ${optionalString withSpotify "--set CLEMENTINE_SPOTIFYBLOB \"$blob/libexec/clementine\""} \
> +      --prefix GST_PLUGIN_SYSTEM_PATH : "$GST_PLUGIN_SYSTEM_PATH"
> +
> +  mkdir -p $out/share

Adding `ecm` to `buildInputs` and using `makeQtWrapper` should make this unnecessary.
