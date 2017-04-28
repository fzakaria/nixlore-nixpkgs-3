From: "lheckemann" <lheckemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Weechat plugin split
Date: Fri, 28 Apr 2017 12:10:11 +0000
Message-ID: <25274.rc113916426@nixpkgs.nixlore.dev>
In-Reply-To: <25274.rc113916272@nixpkgs.nixlore.dev>
References: <25274@nixpkgs.nixlore.dev> <25274.rc113916272@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/25274#discussion_r113916426
X-GitHub-Login: lheckemann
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

No, it's master as of yesterday + my patch. I've changed it back to use v1.7.1 plus my patch
https://github.com/NixOS/nixpkgs/pull/25274/commits/368edaf44f4224e8699b9c66035716ae892d0fe2
