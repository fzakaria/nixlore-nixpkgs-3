From: "tazjin" <tazjin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] nixos/mailman: lots of big improvements
Date: Sat, 11 Jan 2020 17:18:35 +0000
Message-ID: <77444.rc365532221@nixpkgs.nixlore.dev>
In-Reply-To: <77444.patch.3561d103c2f0@nixpkgs.nixlore.dev>
References: <77444@nixpkgs.nixlore.dev> <77444.patch.3561d103c2f0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/77444#discussion_r365532221
X-GitHub-Login: tazjin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/mail/mailman/default.nix b/pkgs/servers/mail/mailman/default.nix
> @@ -27,15 +27,12 @@ buildPythonPackage rec {
> [...]
>  
>    # Mailman assumes that those scripts in $out/bin are Python scripts. Wrapping
> -  # them in shell code breaks this assumption. The proper way to use mailman is
> -  # to create a specialized python interpreter:
> -  #
> -  #   python37.withPackages (ps: [ps.mailman])
> +  # them in shell code breaks this assumption. Use the wrapped version (see
> +  # wrapper.nix) if you need the CLI (rather than the Python library).

Filename seems to be `wrapped.nix`, not `wrapper.nix`.
