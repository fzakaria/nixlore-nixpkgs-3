From: "pjones" <pjones@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] blackmagic init at 1.6.1
Date: Tue, 27 Jun 2017 20:33:33 +0000
Message-ID: <26584.rc124387847@nixpkgs.nixlore.dev>
In-Reply-To: <26584.rc124387152@nixpkgs.nixlore.dev>
References: <26584@nixpkgs.nixlore.dev> <26584.rc124387152@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/26584#discussion_r124387847
X-GitHub-Login: pjones
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/misc/blackmagic/default.nix b/pkgs/development/tools/misc/blackmagic/default.nix
> @@ -0,0 +1,54 @@
> [...]
> +    fetchSubmodules = true;
> +  };
> +
> +  buildInputs = [
> +    gcc-arm-embedded
> +    libftdi
> +    python
> +    pythonPackages.intelhex

It has one executable that can be used when you don't have the proper hardware.  When you do have the proper hardware the package includes the built firmware so you can flash your device.
