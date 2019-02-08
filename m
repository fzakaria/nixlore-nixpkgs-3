From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gradio: clean-up
Date: Fri, 08 Feb 2019 17:36:01 +0000
Message-ID: <55452.rc255168085@nixpkgs.nixlore.dev>
In-Reply-To: <55452.rc255151961@nixpkgs.nixlore.dev>
References: <55452@nixpkgs.nixlore.dev> <55452.rc255151961@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/55452#discussion_r255168085
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/gradio/default.nix b/pkgs/applications/audio/gradio/default.nix
> @@ -51,15 +48,20 @@ in stdenv.mkDerivation rec {
>  
>      wrapGAppsHook
>      desktop-file-utils
> -    gsettings-desktop-schemas
> -  ] ++ gst_plugins;

`wrapGAppsHook` picks up the plug-ins from environment variable set by gstreamer setup hook and wraps the executables with the variable, see https://github.com/NixOS/nixpkgs/pull/43150
