From: "raboof" <raboof@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] command-not-found: suggest nix-shell as well
Date: Wed, 04 Dec 2019 17:42:09 +0000
Message-ID: <74993.rc353888067@nixpkgs.nixlore.dev>
In-Reply-To: <74993.rc353882623@nixpkgs.nixlore.dev>
References: <74993@nixpkgs.nixlore.dev> <74993.rc353882623@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/74993#discussion_r353888067
X-GitHub-Login: raboof
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/programs/command-not-found/command-not-found.pl b/nixos/modules/programs/command-not-found/command-not-found.pl
> @@ -7,6 +7,7 @@
>  use Config;
>  
>  my $program = $ARGV[0];
> +my $quoted_command = '"' . shell_quote(@ARGV) . '"';

likely not - but for corner cases what is 'correct' might be different depending on what shell the user is using, and taking that into account seems excessive.
