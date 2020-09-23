From: "ryantm" <ryantm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] vcs: init at 1.13.4
Date: Wed, 23 Sep 2020 04:45:50 +0000
Message-ID: <84287.rc493194304@nixpkgs.nixlore.dev>
In-Reply-To: <84287.patch.6e3319cc950b@nixpkgs.nixlore.dev>
References: <84287@nixpkgs.nixlore.dev> <84287.patch.6e3319cc950b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/84287#discussion_r493194304
X-GitHub-Login: ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/video/vcs/default.nix b/pkgs/applications/video/vcs/default.nix
> @@ -0,0 +1,38 @@
> [...]
> +}:
> +with stdenv.lib;
> +let
> +  version = "1.13.4";
> +  runtimeDeps = [ coreutils ffmpeg gawk gnugrep gnused imagemagick mplayer utillinux ];
> +in
> +stdenv.mkDerivation {
> +  name = "vcs-${version}";

```suggestion
  pname = "vcs";
  inherit version;
```
