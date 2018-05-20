From: "rycee" <rycee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] s-tar: init at 1.5.3
Date: Sun, 20 May 2018 18:08:13 +0000
Message-ID: <40771.rc189466153@nixpkgs.nixlore.dev>
In-Reply-To: <40771.patch.d09580c3c916@nixpkgs.nixlore.dev>
References: <40771@nixpkgs.nixlore.dev> <40771.patch.d09580c3c916@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40771#discussion_r189466153
X-GitHub-Login: rycee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/archivers/star/default.nix b/pkgs/tools/archivers/star/default.nix
> @@ -0,0 +1,34 @@
> [...]
> +  makeFlags = [ "DESTDIR=$(out)" "INS_BASE=/ install"];
> +  postInstall = ''
> +  find $out/bin -type l -delete
> +  rm -r $out/etc $out/include $out/sbin
> +  '';
> +
> +  meta = {
> +    description = "Star is a very fast tar like tape archiver with  improved functionality.";

No need to start the description with the package name and it should not end with a period. Also there is a double space here.

Perhaps change to
```
description = "A very fast tar like tape archiver with improved functionality";
```
