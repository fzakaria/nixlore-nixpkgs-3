From: "etu" <etu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] musly: init at unstable-2017-04-26
Date: Tue, 12 Mar 2019 14:42:23 +0000
Message-ID: <57389.rc264714483@nixpkgs.nixlore.dev>
In-Reply-To: <57389.patch.e3521e9d8fc5@nixpkgs.nixlore.dev>
References: <57389@nixpkgs.nixlore.dev> <57389.patch.e3521e9d8fc5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/57389#discussion_r264714483
X-GitHub-Login: etu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/musly/default.nix b/pkgs/applications/audio/musly/default.nix
> @@ -0,0 +1,36 @@
> [...]
> +  fixupPhase = if stdenv.isDarwin then ''
> +    install_name_tool -change libmusly.dylib $out/lib/libmusly.dylib $out/bin/musly
> +    install_name_tool -change libmusly_resample.dylib $out/lib/libmusly_resample.dylib $out/bin/musly
> +    install_name_tool -change libmusly_resample.dylib $out/lib/libmusly_resample.dylib $out/lib/libmusly.dylib
> +  '' else "";
> +
> +  meta = with stdenv.lib; {
> +    homepage = http://www.musly.org;

Their website supports https, so that's preferred by most people on the internet nowadays.
