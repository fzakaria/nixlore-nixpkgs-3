From: "dtzWill" <dtzWill@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] hyperspace: init at 1.1.4
Date: Thu, 18 Nov 2021 23:07:16 +0000
Message-ID: <73564.rc752693222@nixpkgs.nixlore.dev>
In-Reply-To: <73564.rc531483211@nixpkgs.nixlore.dev>
References: <73564@nixpkgs.nixlore.dev> <73564.rc531483211@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/73564#discussion_r752693222
X-GitHub-Login: dtzWill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/hyperspace/default.nix b/pkgs/applications/misc/hyperspace/default.nix
> @@ -0,0 +1,74 @@
> [...]
> +    mkdir -p $out/bin
> +    ln -s $out/share/hyperspace/hyperspace $out/bin/hyperspace
> +
> +    rm -vrf $out/share/hyperspace/{libGLESv2.so,libEGL.so,swiftshader}
> +
> +    substituteInPlace $out/share/applications/hyperspace.desktop \
> +     --replace 'Exec="/opt/Hyperspace Desktop/hyperspace"' \
> +               'Exec="$out/bin/hyperspace"'

Fixed (looks like comments were unwanted, sounds good!).
