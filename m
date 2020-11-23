From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gnomeExtensions.volume-mixer: bring it back and fix it
Date: Mon, 23 Nov 2020 20:20:20 +0000
Message-ID: <87481.rc528972470@nixpkgs.nixlore.dev>
In-Reply-To: <87481.patch.7a090b839984@nixpkgs.nixlore.dev>
References: <87481@nixpkgs.nixlore.dev> <87481.patch.7a090b839984@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/87481#discussion_r528972470
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/desktops/gnome-3/extensions/volume-mixer/default.nix b/pkgs/desktops/gnome-3/extensions/volume-mixer/default.nix
> @@ -0,0 +1,47 @@
> [...]
> +stdenv.mkDerivation rec {
> +  pname = "gnome-shell-volume-mixer";
> +  version = "3.36.6";
> +
> +  src = fetchFromGitHub {
> +    owner = "aleho";
> +    repo = "gnome-shell-volume-mixer";
> +    rev = "${version}";

```suggestion
    rev = version;
```
