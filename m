From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] qMasterPassword: init at 1.2.2
Date: Sat, 19 Jan 2019 18:00:23 +0000
Message-ID: <53452.rc249252459@nixpkgs.nixlore.dev>
In-Reply-To: <53452.patch.c53fe37d0e7f@nixpkgs.nixlore.dev>
References: <53452@nixpkgs.nixlore.dev> <53452.patch.c53fe37d0e7f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/53452#discussion_r249252459
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/qMasterPassword/default.nix b/pkgs/applications/misc/qMasterPassword/default.nix
> @@ -0,0 +1,33 @@
> [...]
> +    mv data/icons/* $out/share/icons/qmasterpassword
> +  '';
> +
> +  meta = with stdenv.lib; {
> +      description = "Stateless Master Password Manager";
> +      homepage = https://github.com/bkueng/qMasterPassword;
> +      license = licenses.gpl3;
> +      maintainers = [ maintainers.tadeokondrak ];

You need to define `meta.platforms` (https://nixos.org/nixpkgs/manual/#chap-meta)
