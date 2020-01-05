From: "ryantm" <ryantm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Wikidpad: init at WikidPad-2-3-beta13_01
Date: Sun, 05 Jan 2020 19:46:41 +0000
Message-ID: <57835.rc363113102@nixpkgs.nixlore.dev>
In-Reply-To: <57835.patch.b0b48bee5448@nixpkgs.nixlore.dev>
References: <57835@nixpkgs.nixlore.dev> <57835.patch.b0b48bee5448@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/57835#discussion_r363113102
X-GitHub-Login: ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/office/wikidpad/2.3.nix b/pkgs/applications/office/wikidpad/2.3.nix
> @@ -0,0 +1,38 @@
> +#References
> +# http://trac.wikidpad2.webfactional.com/wiki/InstallLinux
> +
> +{stdenv, lib, fetchFromGitHub, python27, makeWrapper, wrapGAppsHook}:
> +let
> +  fetchGitHubJSON = file: fetchFromGitHub { inherit (lib.importJSON file) owner repo rev sha256; };

To me, it seems excessive to have this JSON file and all this extra machinery to fetch the source when we are only getting one revision. Can we make this just be a normal fetchFromGitHub, like most of nixpkgs?
