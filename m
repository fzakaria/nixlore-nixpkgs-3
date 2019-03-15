From: "ryantm" <ryantm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] parlatype: init at version 1.6-beta
Date: Fri, 15 Mar 2019 02:15:26 +0000
Message-ID: <57593.rc265829645@nixpkgs.nixlore.dev>
In-Reply-To: <57593.patch.01a84c19a0ec@nixpkgs.nixlore.dev>
References: <57593@nixpkgs.nixlore.dev> <57593.patch.01a84c19a0ec@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/57593#discussion_r265829645
X-GitHub-Login: ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/parlatype/default.nix b/pkgs/applications/audio/parlatype/default.nix
> @@ -0,0 +1,69 @@
> [...]
> +stdenv.mkDerivation rec {
> +  name = "parlatype-${version}";
> +  version = "v1.6-beta";
> +
> +  src = fetchFromGitHub {
> +    owner  = "gkarsay";
> +    repo   = "parlatype";
> +    rev    = "98fffe19b7a0b9bdc893309321f435338a58423f";

```suggestion
    rev    = "v${version}";
```
It is better to use a  tag instead of a git commit, because it allows for automated updates.
