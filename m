From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] demoit: init at unstable-2019-03-29
Date: Wed, 10 Apr 2019 16:15:44 +0000
Message-ID: <56234.rc274045404@nixpkgs.nixlore.dev>
In-Reply-To: <56234.rc273286831@nixpkgs.nixlore.dev>
References: <56234@nixpkgs.nixlore.dev> <56234.rc273286831@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/56234#discussion_r274045404
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/demoit/default.nix b/pkgs/servers/demoit/default.nix
> @@ -0,0 +1,23 @@
> [...]
> +  version = "20190215";
> +  goPackagePath = "github.com/dgageot/demoit";
> +
> +  src = fetchFromGitHub {
> +    owner = "dgageot";
> +    repo = "demoit";
> +    rev = "391ed33bfb6b459689e0f879dcf071bb4eee1608";
> +    sha256 = "13jk1r4xillcwf4biqr0cyvdvm62kg808pq8fxlqsd47nw3l8pp1";

@freezeboy how are you getting your sha256 hashes? For the new revision you listed you should run this: `nix-prefetch-git --url https://github.com/dgageot/demoit.git --rev ec70fbdf5a5e92fa1c06d8f039f7d388e0237ba2` which gives `01584cxlnrc928sw7ldmi0sm7gixmwnawy3c5hd79rqkw8r0gbk0`.
