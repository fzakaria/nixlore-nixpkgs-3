From: "bhipple" <bhipple@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] freeipa: init at 4.4.3
Date: Mon, 06 Jul 2020 01:42:17 +0000
Message-ID: <22789.rc449947144@nixpkgs.nixlore.dev>
In-Reply-To: <22789.patch.d1e299231e89@nixpkgs.nixlore.dev>
References: <22789@nixpkgs.nixlore.dev> <22789.patch.d1e299231e89@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/22789#discussion_r449947144
X-GitHub-Login: bhipple
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/freeipa/default.nix b/pkgs/os-specific/linux/freeipa/default.nix
> @@ -0,0 +1,135 @@
> [...]
> +  '';
> +
> +  NIX_CFLAGS_COMPILE = "-I${dirsrv}/include/dirsrv";
> +  pythonPath = pythonInputs;
> +  prefix = "/";
> +
> +  # Building and installing the server fails with silent Rhino errors, skipping
> +  # for now. Need a newer Rhino version.

Do we have this how, or still the case?
