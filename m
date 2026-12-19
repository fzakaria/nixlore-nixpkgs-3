From: "novalkun" <novalkun@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/nordvpn: add gui.enable option
Date: Sat, 19 Dec 2026 09:24:05 +0000
Message-ID: <602182.rc4987185995@nixpkgs.nixlore.dev>
In-Reply-To: <602182.patch.631f39e6ee52@nixpkgs.nixlore.dev>
References: <602182@nixpkgs.nixlore.dev> <602182.patch.631f39e6ee52@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/602182#discussion_r4987185995
X-GitHub-Login: novalkun
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/release-notes/rl-2705.section.md b/doc/release-notes/rl-2705.section.md
> @@ -72,6 +72,8 @@
>  
>  - `godot-mono` now supports using a dotnet version other than the one it was built with. To do so, override `useDotnetFromEnv` to `true` in the package and add your desired dotnet version (or versions using `dotnetCorePackages.combinePackages`) to your build time environment, e.g. in `stdenv.mkDerivation`'s `nativeBuildInputs`.
>  
> +- `nordvpn` now supports Meshnet. The new `nordvpn.gui.enable` option (default `true`) installs `nordvpn-gui` and enables the graphics drivers that its Flutter UI requires. Set the option to `false` for a CLI-only setup.

The option name is missing the `services.` prefix.

```suggestion
- `nordvpn` now supports Meshnet. The new `services.nordvpn.gui.enable` option (default `true`) installs `nordvpn-gui` and enables the graphics drivers that its Flutter UI requires. Set the option to `false` for a CLI-only setup.
```
