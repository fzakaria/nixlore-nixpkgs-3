From: "me-and" <me-and@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python313Packages.dearpygui: init at 2.1.1
Date: Wed, 23 Dec 2026 14:58:33 +0000
Message-ID: <425530.rc5034292902@nixpkgs.nixlore.dev>
In-Reply-To: <425530.patch.8e943d9beeb0@nixpkgs.nixlore.dev>
References: <425530@nixpkgs.nixlore.dev> <425530.patch.8e943d9beeb0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/425530#discussion_r5034292902
X-GitHub-Login: me-and
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/dearpygui/default.nix b/pkgs/development/python-modules/dearpygui/default.nix
> @@ -0,0 +1,100 @@
> [...]
> +in
> +buildPythonPackage (finalAttrs: {
> +  pname = "dearpygui";
> +  version = "2.3.1";
> +  format = "wheel";
> +
> +  # Upstream GitHub source archives produce a different hash on each download,
> +  # so build from the stable wheels published on PyPI instead.

I'm currently doing a bunch of work on the Git based fetchers as part of #567918, and this alarms me. Can you give me a bit more context on what you were doing to download the source archives? If you're using `fetchFromGitHub`, I'd expect them to be stable unless the upstream project is doing something very odd like moving tags around.
