From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] command-not-found: suggest nix-shell as well
Date: Wed, 04 Dec 2019 17:30:04 +0000
Message-ID: <74993.rc353882594@nixpkgs.nixlore.dev>
In-Reply-To: <74993.patch.eb55292a97c2@nixpkgs.nixlore.dev>
References: <74993@nixpkgs.nixlore.dev> <74993.patch.eb55292a97c2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/74993#discussion_r353882594
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/programs/command-not-found/command-not-found.pl b/nixos/modules/programs/command-not-found/command-not-found.pl
> @@ -46,6 +50,8 @@
>  several packages. You can install it by typing one of the following:
>  EOF
>      print STDERR "  nix-env -iA nixos.$_->{package}\n" foreach @$res;
> +    print STDERR "\nOr run it once with:\n";
> +    print STDERR "  nix-shell -p $_->{package} --run $quoted_command\n" foreach @$res;

same here
