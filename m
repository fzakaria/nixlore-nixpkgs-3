From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] command-not-found: suggest nix-shell as well
Date: Wed, 04 Dec 2019 17:36:06 +0000
Message-ID: <74993.rc353885367@nixpkgs.nixlore.dev>
In-Reply-To: <74993.rc353882535@nixpkgs.nixlore.dev>
References: <74993@nixpkgs.nixlore.dev> <74993.rc353882535@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/74993#discussion_r353885367
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/programs/command-not-found/command-not-found.pl b/nixos/modules/programs/command-not-found/command-not-found.pl
> @@ -38,6 +39,9 @@
>          print STDERR <<EOF;
>  The program ‘$program’ is currently not installed. You can install it by typing:
>    nix-env -iA nixos.$package
> +
> +Or run it once with:
> +  nix-shell -p $package --run $quoted_command

yes, I've seen that change. That's really backwards. `nix-shell` is causing lots of trouble for just running applications because of the hooks, now we have a solution, and then it would "disappear" again :confused:
