From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] mininet: init at 2.3.0d4
Date: Wed, 06 Jun 2018 03:19:08 +0000
Message-ID: <41261.rc193281023@nixpkgs.nixlore.dev>
In-Reply-To: <41261.patch.cbddb0701ad4@nixpkgs.nixlore.dev>
References: <41261@nixpkgs.nixlore.dev> <41261.patch.cbddb0701ad4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41261#discussion_r193281023
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -20569,6 +20571,33 @@ with pkgs;
> [...]
> +  #   in  pkgs.runCommand "mnexec-wrapper"
> +  #   { buildInputs = [ pkgs.makeWrapper ]; }
> +  #   ''
> +  #     # This wrapper prevents from polluting PATH
> +  #     makeWrapper ${mnApp}/bin/mn \
> +  #       $out/bin/mn \
> +  #       --prefix PATH : "${pkgs.telnet}/bin/telnet"
> +  #   '';

Those lines should be removed from all-packages.nix. mn can be wrapped in the package.
