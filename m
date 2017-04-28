From: "garbas" <garbas@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Weechat plugin split
Date: Fri, 28 Apr 2017 12:10:37 +0000
Message-ID: <25274.rc113916480@nixpkgs.nixlore.dev>
In-Reply-To: <25274.rc113916272@nixpkgs.nixlore.dev>
References: <25274@nixpkgs.nixlore.dev> <25274.rc113916272@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/25274#discussion_r113916480
X-GitHub-Login: garbas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/irc/weechat/default.nix b/pkgs/applications/networking/irc/weechat/default.nix
> @@ -18,64 +19,92 @@ assert tclSupport -> tcl != null;
> [...]
> -stdenv.mkDerivation rec {
> -  version = "1.7.1";
> -  name = "weechat-${version}";
> +      # TODO: use next stable version
> +      src = fetchFromGitHub {
> +        owner = "lheckemann";
> +        repo = "weechat";
> +        rev = "546e260fd58e41db20e7bc4ec5585e93fb6994c1";

sorry commenting on old code :)
