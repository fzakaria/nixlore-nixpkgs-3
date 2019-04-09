From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] demoit: init at unstable-2019-03-29
Date: Tue, 09 Apr 2019 00:27:23 +0000
Message-ID: <56234.rc273286831@nixpkgs.nixlore.dev>
In-Reply-To: <56234.patch.5e4ca6a0da6e@nixpkgs.nixlore.dev>
References: <56234@nixpkgs.nixlore.dev> <56234.patch.5e4ca6a0da6e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/56234#discussion_r273286831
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

Tried to build, saw this:
```
hash mismatch in fixed-output derivation '/nix/store/swzqsc7yrwair0dsvfx6nkf5dfkdgp45-source':
  wanted: sha256:13jk1r4xillcwf4biqr0cyvdvm62kg808pq8fxlqsd47nw3l8pp1
  got:    sha256:03h0ad3v9xfigrppbcxiykzgcrv3dnarm7m1vixi2j4n1340f7q6
```
