From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Update git dit
Date: Sun, 15 Oct 2017 10:53:00 +0000
Message-ID: <30425.rc144715961@nixpkgs.nixlore.dev>
In-Reply-To: <30425.patch.b9ce37ad200c@nixpkgs.nixlore.dev>
References: <30425@nixpkgs.nixlore.dev> <30425.patch.b9ce37ad200c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/30425#discussion_r144715961
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/version-management/git-and-tools/git-dit/default.nix b/pkgs/applications/version-management/git-and-tools/git-dit/default.nix
> @@ -1,39 +1,32 @@
> [...]
> -    # from the Makefile
> -    ${stdenv.lib.getBin pandoc}/bin/pandoc -s -t man git-dit.1.md \
> -                                           -o $out/share/man/man1/git-dit.1
> -    cp git-dit* $out/bin
> -  '';
> +  depsSha256 = "1z2n3z5wkh5z5vc976yscq77fgjszwzwlrp7g17hmsbhzx6x170h";
> +
> +  buildInputs = with pkgs; [

we do never import `pkgs` directly. Otherwise we loose the ability to override single dependencies.
