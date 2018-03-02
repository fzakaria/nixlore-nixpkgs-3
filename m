From: "leenaars" <leenaars@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Eduvpn client: init at 1.0.1
Date: Fri, 02 Mar 2018 22:51:11 +0000
Message-ID: <36122.rc171983548@nixpkgs.nixlore.dev>
In-Reply-To: <36122.rc171956357@nixpkgs.nixlore.dev>
References: <36122@nixpkgs.nixlore.dev> <36122.rc171956357@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36122#discussion_r171983548
X-GitHub-Login: leenaars
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/python-eduvpn-client/default.nix b/pkgs/applications/networking/python-eduvpn-client/default.nix
> @@ -0,0 +1,46 @@
> +{ pkgs, stdenv, fetchFromGitHub, pythonPackages, gtk3, libnotify
> +, gobjectIntrospection, networkmanager_openvpn, wrapGAppsHook
> +, gdk_pixbuf }:
> +
> +  with pythonPackages;

pythonPackages is needed in other places too. You made me realise that I could remove those as well.
