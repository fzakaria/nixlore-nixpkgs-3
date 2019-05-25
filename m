From: "abbradar" <abbradar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos: Don't set LD_LIBRARY_PATH for graphics drivers that don't need it.
Date: Sat, 25 May 2019 23:24:16 +0000
Message-ID: <61981.rc287577471@nixpkgs.nixlore.dev>
In-Reply-To: <61981.patch.370d3af0c40c@nixpkgs.nixlore.dev>
References: <61981@nixpkgs.nixlore.dev> <61981.patch.370d3af0c40c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/61981#discussion_r287577471
X-GitHub-Login: abbradar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/hardware/opengl.nix b/nixos/modules/hardware/opengl.nix
> @@ -118,6 +118,18 @@ in
>            set. This can be used to add OpenCL drivers, VA-API/VDPAU drivers etc.
>          '';
>        };
> +
> +      setLdLibraryPath = mkOption {

Maybe make this `internal = true;`?
