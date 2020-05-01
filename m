From: "SFrijters" <SFrijters@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] terminator: 1.91 -> 1.92
Date: Fri, 01 May 2020 16:37:24 +0000
Message-ID: <86462.rc418623288@nixpkgs.nixlore.dev>
In-Reply-To: <86462.rc418614341@nixpkgs.nixlore.dev>
References: <86462@nixpkgs.nixlore.dev> <86462.rc418614341@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/86462#discussion_r418623288
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/terminator/default.nix b/pkgs/applications/misc/terminator/default.nix
> @@ -1,24 +1,56 @@
> [...]
>  
> -  src = fetchurl {
> -    url = "https://launchpad.net/terminator/gtk3/${version}/+download/${name}.tar.gz";
> -    sha256 = "95f76e3c0253956d19ceab2f8da709a496f1b9cf9b1c5b8d3cd0b6da3cc7be69";
> +  src = fetchFromGitHub {
> +    owner = "gnome-terminator";
> +    repo = "terminator";
> +    rev = "bb24273eb40dc5eac97de74064488701fa40a743";

Good point! The PR was already merged though - should I open a new one for the fixup, or reopen this one?
