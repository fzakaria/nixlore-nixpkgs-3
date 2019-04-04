From: "symphorien" <symphorien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] edb: init at 1.3.0
Date: Thu, 04 Apr 2019 15:38:47 +0000
Message-ID: <58962.rc272241865@nixpkgs.nixlore.dev>
In-Reply-To: <58962.patch.7765e95402f4@nixpkgs.nixlore.dev>
References: <58962@nixpkgs.nixlore.dev> <58962.patch.7765e95402f4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/58962#discussion_r272241865
X-GitHub-Login: symphorien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/misc/edb/default.nix b/pkgs/development/tools/misc/edb/default.nix
> @@ -0,0 +1,38 @@
> [...]
> +  version = "2019-04-04";
> +
> +  src = fetchFromGitHub {
> +    owner = "eteran";
> +    repo = "edb-debugger";
> +    rev = "77e5ebf497ff489827fe1b4b5861a77688aa3729";
> +    fetchSubmodules = true;
> +    sha256 = "1pfz65q5p1cpr2jz8mwpdhyckk7rx21inha4a65ykpim745n18c5";

When building I got:
```
hash mismatch in fixed-output derivation '/nix/store/36lqk5j7zcmi05dc8rfyzhiznfzfh0q9-source':
  wanted: sha256:1pfz65q5p1cpr2jz8mwpdhyckk7rx21inha4a65ykpim745n18c5
  got:    sha256:1mmw0pgb1zgqsjzgshrpw988higzbm84wk8k6kaqahxwh131xq1y
```
The `fetchSubmodule` option is problematic because it is hard to make it deterministic. It would be nice if you find a way to build qhexview as a separate derivation, and use it as a normal dependency instead of a submodule. Then the non-determinism would disappear. Of course, depending on the build system of edb, this may or may not be feasible.
