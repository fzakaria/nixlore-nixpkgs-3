From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mkchromecast: init at 0.3.8.1
Date: Sat, 13 Apr 2019 19:53:36 +0000
Message-ID: <57033.rc275130228@nixpkgs.nixlore.dev>
In-Reply-To: <57033.rc266980152@nixpkgs.nixlore.dev>
References: <57033@nixpkgs.nixlore.dev> <57033.rc266980152@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/57033#discussion_r275130228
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

Since "master is actually more stable and supports the latest PyChromecast as well", we should definitely override the PyChromecast version as long as we're using version 0.3.8.1.
