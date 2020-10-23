From: "samuelgrf" <samuelgrf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] sia-ui: init at 1.4.3
Date: Fri, 23 Oct 2020 13:22:57 +0000
Message-ID: <81976.rc510879954@nixpkgs.nixlore.dev>
In-Reply-To: <81976.rc503459400@nixpkgs.nixlore.dev>
References: <81976@nixpkgs.nixlore.dev> <81976.rc503459400@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/81976#discussion_r510879954
X-GitHub-Login: samuelgrf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/blockchains/sia-ui/default.nix b/pkgs/applications/blockchains/sia-ui/default.nix
> @@ -0,0 +1,34 @@
> [...]
> +    substituteInPlace $out/share/applications/sia-ui.desktop \
> +      --replace 'Exec=AppRun' 'Exec=${pname}'
> +  '';
> +
> +  meta = with stdenv.lib; {
> +    description = "A electron webapp to manage and interface with the Sia daemon";
> +    homepage = "https://sia.tech/";
> +    license = licenses.mit;

I think any application that deals with cryptography or even money in this case should be compiled from source if possible.
