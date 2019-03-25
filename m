From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mkchromecast: init at 0.3.8.1
Date: Mon, 25 Mar 2019 08:02:21 +0000
Message-ID: <57033.rc268520234@nixpkgs.nixlore.dev>
In-Reply-To: <57033.rc266980152@nixpkgs.nixlore.dev>
References: <57033@nixpkgs.nixlore.dev> <57033.rc266980152@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/57033#discussion_r268520234
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/mkchromecast/default.nix b/pkgs/applications/networking/mkchromecast/default.nix
> @@ -0,0 +1,87 @@
> [...]
> +
> +  # Build instructions are macOS specific in 0.3.8.1;
> +  # master has Linux build instructions but awaiting new release.
> +  dontBuild = true;
> +
> +  format = "other";
> +
> +  # Relies on an old version (0.7.7) of PyChromecast unavailable in Nixpkgs.

No need to package it separately, Just use `packageOverrides` as is e.g. done in pkgs/applications/misc/khard/default.nix.
