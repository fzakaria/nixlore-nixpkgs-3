From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] spdk: init at 18.04-pre
Date: Sun, 22 Apr 2018 01:33:03 +0000
Message-ID: <39138.rc183223285@nixpkgs.nixlore.dev>
In-Reply-To: <39138.patch.7d44b6525cc9@nixpkgs.nixlore.dev>
References: <39138@nixpkgs.nixlore.dev> <39138.patch.7d44b6525cc9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39138#discussion_r183223285
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/misc/drivers/spdk/default.nix b/pkgs/misc/drivers/spdk/default.nix
> @@ -0,0 +1,49 @@
> [...]
> +  version = "v18.04-pre";
> +
> +  src = fetchFromGitHub {
> +    repo = "spdk";
> +    owner = "spdk";
> +    rev = "a3f8876777762f9b99544b78ee0b24ff66266c5c";
> +    sha256 = "1hb22h8c8b3q91ypfj084ic8gw1fibhfckivfgl334hbbxvay0j0";
> +    fetchSubmodules = true;

It would be nice if could avoid this. I'm not sure how the build system works but we do have "dpdk" packaged already - maybe you can get spdk to use it?
