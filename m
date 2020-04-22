From: "notpeelz" <notpeelz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] improve obs-v4l2sink
Date: Wed, 22 Apr 2020 14:15:31 +0000
Message-ID: <85690.rc413021226@nixpkgs.nixlore.dev>
In-Reply-To: <85690.rc412949134@nixpkgs.nixlore.dev>
References: <85690@nixpkgs.nixlore.dev> <85690.rc412949134@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85690#discussion_r413021226
X-GitHub-Login: notpeelz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/video/obs-studio/v4l2sink.nix b/pkgs/applications/video/obs-studio/v4l2sink.nix
> @@ -1,42 +1,49 @@
> [...]
> +}:
>  
> -stdenv.mkDerivation {
> -  pname = "obs-v4l2sink-unstable";
> -  version = "20181012";
> +stdenv.mkDerivation rec {
> +  pname = "obs-v4l2sink";
> +  version = "0.1.0";

OBS doesn't seem to recognize the plugin since I upgraded to 20.03 (even with the current derivation on master).

Edit: works now -- it had to do with obs recursively looking for `bin/64bit` in my plugins folder on 19.09. Not sure why...
