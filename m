From: "Synthetica9" <Synthetica9@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] wmfocus: init at 1.0.2
Date: Tue, 02 Oct 2018 15:18:59 +0000
Message-ID: <47662.rc221995399@nixpkgs.nixlore.dev>
In-Reply-To: <47662.rc221988076@nixpkgs.nixlore.dev>
References: <47662@nixpkgs.nixlore.dev> <47662.rc221988076@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47662#discussion_r221995399
X-GitHub-Login: Synthetica9
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/window-managers/i3/wmfocus.nix b/pkgs/applications/window-managers/i3/wmfocus.nix
> @@ -0,0 +1,38 @@
> [...]
> +in
> +rustPlatform.buildRustPackage {
> +  inherit pname version;
> +  name = "${pname}-${version}";
> +
> +  buildInputs = [python3 pkgconfig glib xorg.libX11 cmake cairo xorg.libX11];
> +  nativeBuildInputs = [libxkbcommon xorg.libxcb xorg.xcbutilkeysyms];
> +

@xeji 2255419
