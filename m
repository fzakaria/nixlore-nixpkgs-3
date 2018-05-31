From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] mininet: init at 2.3.0d4
Date: Thu, 31 May 2018 12:06:34 +0000
Message-ID: <41261.rc192076573@nixpkgs.nixlore.dev>
In-Reply-To: <41261.patch.cbddb0701ad4@nixpkgs.nixlore.dev>
References: <41261@nixpkgs.nixlore.dev> <41261.patch.cbddb0701ad4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41261#discussion_r192076573
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -20571,6 +20571,20 @@ with pkgs;
> [...]
> +      mnApp = with pythonPackages; toPythonApplication mininet-python;
> +    in  pkgs.runCommand "mnexec-wrapper"
> +    { buildInputs = [ pkgs.makeWrapper ]; }
> +    ''
> +      # This wrapper prevents from polluting PATH
> +      makeWrapper ${mnApp}/bin/mn \
> +        $out/bin/mn \
> +        --prefix PATH : "${pkgs.telnet}/bin/telnet"

too much code for in `all-packages.nix`.
