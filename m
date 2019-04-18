From: "Shou" <Shou@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mkchromecast: init at 0.3.8.1
Date: Thu, 18 Apr 2019 18:31:24 +0000
Message-ID: <57033.rc276783326@nixpkgs.nixlore.dev>
In-Reply-To: <57033.rc266980152@nixpkgs.nixlore.dev>
References: <57033@nixpkgs.nixlore.dev> <57033.rc266980152@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/57033#discussion_r276783326
X-GitHub-Login: Shou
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

Would it benefit us when the tests aren't really useful here? Could we just do this for the one targeting `master`?
