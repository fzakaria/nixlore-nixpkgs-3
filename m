From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stumpish: init at 0.0.1
Date: Tue, 31 Jul 2018 08:23:46 +0000
Message-ID: <44016.rc206436350@nixpkgs.nixlore.dev>
In-Reply-To: <44016.patch.a2fafda55a30@nixpkgs.nixlore.dev>
References: <44016@nixpkgs.nixlore.dev> <44016.patch.a2fafda55a30@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44016#discussion_r206436350
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/window-managers/stumpish/default.nix b/pkgs/applications/window-managers/stumpish/default.nix
> @@ -0,0 +1,41 @@
> [...]
> +
> +  buildPhase = ''
> +    mkdir -p $out/bin
> +  '';
> +
> +  installPhase = ''
> +    cp $src/util/stumpish/stumpish $out/bin
> +    chmod +x $out/bin/stumpish

This should not be necessary.
