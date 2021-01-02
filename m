From: "ryneeverett" <ryneeverett@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/firejail: add wrappedPackages option
Date: Sat, 02 Jan 2021 06:07:44 +0000
Message-ID: <45469.rc550848620@nixpkgs.nixlore.dev>
In-Reply-To: <45469.rc222226197@nixpkgs.nixlore.dev>
References: <45469@nixpkgs.nixlore.dev> <45469.rc222226197@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45469#discussion_r550848620
X-GitHub-Login: ryneeverett
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/programs/firejail.nix b/nixos/modules/programs/firejail.nix
> @@ -20,13 +19,37 @@ let
> [...]
> +      name = "firejail-" + pkg.name;
> +      paths = [ pkg ];
> +      buildInputs = with pkgs; [ tree ];
> +      postBuild = ''
> +        for bin in $(find "$out/bin" -type l); do
> +        oldbin="$(readlink "$bin")"
> +        rm "$bin"
> +        cat <<_EOF >"$bin"

I tried this before analyzing it and it failed with `mkdir: cannot create directory '/run': Permission denied` because the second argument to makeWrapper is the destination it tries to create. I don't see how makeWrapper could be made to work here.
