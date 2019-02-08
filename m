From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gradio: clean-up
Date: Fri, 08 Feb 2019 16:52:03 +0000
Message-ID: <55452.rc255152372@nixpkgs.nixlore.dev>
In-Reply-To: <55452.patch.a16073e9832b@nixpkgs.nixlore.dev>
References: <55452@nixpkgs.nixlore.dev> <55452.patch.a16073e9832b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/55452#discussion_r255152372
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/gradio/default.nix b/pkgs/applications/audio/gradio/default.nix
> @@ -13,13 +12,11 @@
> [...]
> -, gst_plugins ? with gst_all_1; [ gst-plugins-good gst-plugins-ugly ]
>  }:
> -let
> -  version = "7.2";
>  
> -in stdenv.mkDerivation rec {
> +stdenv.mkDerivation rec {
>    name = "gradio-${version}";

You can use `pname = "gradio"` now, the name will be created automatically.
