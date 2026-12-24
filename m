From: "Guelakais" <Guelakais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python313Packages.dearpygui: init at 2.1.1
Date: Thu, 24 Dec 2026 09:41:30 +0000
Message-ID: <425530.rc5044663375@nixpkgs.nixlore.dev>
In-Reply-To: <425530.rc5034292902@nixpkgs.nixlore.dev>
References: <425530@nixpkgs.nixlore.dev> <425530.rc5034292902@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/425530#discussion_r5044663375
X-GitHub-Login: Guelakais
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

I believe that, currently, it depends on the fact that I had to use `fetchSubmodules`. With `fetchFromGitHub`, the `dearpygui` package became a total wildcard, where one tag produces a new hash every day. I see this really as a defeat here. I normally use every time the direct git fetcher.
