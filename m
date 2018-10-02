From: "xeji" <xeji@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] wmfocus: init at 1.0.2
Date: Tue, 02 Oct 2018 15:01:31 +0000
Message-ID: <47662.rc221988076@nixpkgs.nixlore.dev>
In-Reply-To: <47662.patch.2255419e9c0d@nixpkgs.nixlore.dev>
References: <47662@nixpkgs.nixlore.dev> <47662.patch.2255419e9c0d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47662#discussion_r221988076
X-GitHub-Login: xeji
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

These `buildInputs` and `nativeBuildInputs` don't look right. `nativeBuildInputs` should only contain packages that need to run at buildtime (here: `pkgconfig` and `python3`). The rest should be `buildInputs`. Some of them, like `cmake` aren't needed at all. I found this to be sufficient to build the package (and it seems to run fine):

```
nativeBuildInputs = [ python3 pkgconfig ];
buildInputs = [ cairo libxkbcommon xorg.xcbutilkeysyms ];
```

These `buildInputs` also match the upstream list of dependencies (minus rust and cargo, which are implied by buildRustPackage).
