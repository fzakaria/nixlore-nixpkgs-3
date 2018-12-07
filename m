From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] podman: init at 1.0.0
Date: Fri, 07 Dec 2018 17:43:58 +0000
Message-ID: <51627.rc239889841@nixpkgs.nixlore.dev>
In-Reply-To: <51627.patch.de5fd9e61104@nixpkgs.nixlore.dev>
References: <51627@nixpkgs.nixlore.dev> <51627.patch.de5fd9e61104@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/51627#discussion_r239889841
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/virtualization/podman/default.nix b/pkgs/applications/virtualization/podman/default.nix
> @@ -0,0 +1,50 @@
> [...]
> +  };
> +  
> +  # Optimizations break compilation of libseccomp c bindings
> +  hardeningDisable = [ "fortify" ];
> +  nativeBuildInputs = [ pkgconfig ];
> +  
> +  buildInputs = [
> +    removeReferencesTo go btrfs-progs libseccomp gpgme lvm2

`removeReferencesTo` goes to `nativeBuildInputs`
