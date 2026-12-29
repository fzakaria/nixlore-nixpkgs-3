From: "me-and" <me-and@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python313Packages.dearpygui: init at 2.1.1
Date: Tue, 29 Dec 2026 21:42:52 +0000
Message-ID: <425530.rc5091465444@nixpkgs.nixlore.dev>
In-Reply-To: <425530.rc5034292902@nixpkgs.nixlore.dev>
References: <425530@nixpkgs.nixlore.dev> <425530.rc5034292902@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/425530#discussion_r5091465444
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

That really shouldn't make a difference. `fetchSubmodules` will mean `fetchFromGitHub` uses `fetchgit` rather than `fetchzip`, but the hash should be entirely stable. The submodules that get fetched are fetched at a specific Git commit, so there's no scope for them to change unless the commit you're fetching changes.

Do you still have the code you were using to fetch this source? I'd like to have a look and see why it would produce an unstable hash.
