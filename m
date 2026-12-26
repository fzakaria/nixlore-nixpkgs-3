From: "Shangshui0302" <Shangshui0302@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] strata: init at 1.5.0
Date: Sat, 26 Dec 2026 09:28:52 +0000
Message-ID: <570118.rc5059847471@nixpkgs.nixlore.dev>
In-Reply-To: <570118.rc5056284495@nixpkgs.nixlore.dev>
References: <570118@nixpkgs.nixlore.dev> <570118.rc5056284495@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/570118#discussion_r5059847471
X-GitHub-Login: Shangshui0302
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261226092852.VRXqh09LEqeqrpUPN3iVTZw-nBkQExfQSXYnpRLYWlg@z>

> diff --git a/pkgs/by-name/st/strata/package.nix b/pkgs/by-name/st/strata/package.nix
> @@ -0,0 +1,249 @@
> [...]
> +    )
> +  '';
> +
> +  postInstall = ''
> +    install -Dm644 data/io.github.lgse.Strata.desktop \
> +      "$out/share/applications/io.github.lgse.Strata.desktop"
> +    substituteInPlace "$out/share/applications/io.github.lgse.Strata.desktop" \
> +      --replace-fail 'Exec=strata %U' "Exec=$out/bin/strata %U"

Thanks for catching this! Removed the `Exec` substitution in `c0e64d9c4c04` so the installed `.desktop` file keeps `Exec=strata %U` (`Icon=io.github.lgse.Strata` was already a basename), and updated `installCheckPhase` accordingly.
