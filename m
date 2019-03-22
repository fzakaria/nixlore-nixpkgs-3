From: "samueldr" <samueldr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bicon: init at unstable-2018-08-10
Date: Fri, 22 Mar 2019 18:52:14 +0000
Message-ID: <58128.rc268298973@nixpkgs.nixlore.dev>
In-Reply-To: <58128.patch.fd898f66949e@nixpkgs.nixlore.dev>
References: <58128@nixpkgs.nixlore.dev> <58128.patch.fd898f66949e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/58128#discussion_r268298973
X-GitHub-Login: samueldr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/bicon/default.nix b/pkgs/applications/misc/bicon/default.nix
> @@ -0,0 +1,42 @@
> [...]
> +stdenv.mkDerivation rec {
> +  pname = "bicon";
> +  version = "38725c062a83ab19c4e4b4bc20eb9535561aa76c";
> +
> +  src = fetchFromGitHub {
> +    owner = "behdad";
> +    repo = pname;
> +    rev = "${version}";

If `version` ends-up being set to `0.5`, use of `rev = version` would be fine. Do note that `"${something}" == something` when `something` is a string

```
nix-repl> let something = "hi"; in "${something}" == something
true

nix-repl> let something = 1; in "${something}" == something
error: cannot coerce an integer to a string, at (string):1:24
```

So it would be better to drop the string antiquotation (interpolation) here.

* * *

If using the git revision is preferred, the git hash should be moved there since the version will be a dated one.
