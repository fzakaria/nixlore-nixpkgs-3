From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] treewide: enable working, fix fixable, disable broken tests
Date: Thu, 09 Aug 2018 17:45:38 +0000
Message-ID: <44825.rc209019850@nixpkgs.nixlore.dev>
In-Reply-To: <44825.patch.4715cfe59fc4@nixpkgs.nixlore.dev>
References: <44825@nixpkgs.nixlore.dev> <44825.patch.4715cfe59fc4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44825#discussion_r209019850
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/vala/default.nix b/pkgs/development/compilers/vala/default.nix
> @@ -26,6 +27,19 @@ let
> [...]
> +    '';
> +
> +    # ''
> +    #   # disable dbus tests
> +    #   sed -i -e 's@dbus/[^ ]*\.\(test\|vala\)@@g' tests/Makefile.am
> +    # '';
> +    #
> +    # checkInputs = [ automake_1_15 ];

This looks like we should just leave off it isn't working.
