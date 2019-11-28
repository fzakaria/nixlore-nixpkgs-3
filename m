From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sourcetrail: 2019.3.46 -> 2019.4.1
Date: Thu, 28 Nov 2019 13:44:51 +0000
Message-ID: <73974.rc351785961@nixpkgs.nixlore.dev>
In-Reply-To: <73974.rc351719349@nixpkgs.nixlore.dev>
References: <73974@nixpkgs.nixlore.dev> <73974.rc351719349@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/73974#discussion_r351785961
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/sourcetrail/default.nix b/pkgs/development/tools/sourcetrail/default.nix
> @@ -1,77 +1,29 @@
> [...]
> -    EOF
> -
> -    chmod +x $out/bin/sourcetrail
> -
> -    runHook postInstall
> -  '';
> +  nativeBuildInputs = [ boost168 cmake qt512.qtbase qt512.qtsvg ];
> +  buildInputs = [ dbus expat git openssl python3 zlib ];

Then it is likely executed at build time and should go to `nativeBuildInputs`. Though note that `fetchFromGitHub` strips the `.git` directory so `git` will not be of any help.
