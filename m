From: "srhb" <srhb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] jcal: init at 0.4.1
Date: Sat, 16 Mar 2019 17:45:20 +0000
Message-ID: <57760.rc266209374@nixpkgs.nixlore.dev>
In-Reply-To: <57760.patch.c3e17e7d764c@nixpkgs.nixlore.dev>
References: <57760@nixpkgs.nixlore.dev> <57760.patch.c3e17e7d764c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/57760#discussion_r266209374
X-GitHub-Login: srhb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/jcal/default.nix b/pkgs/development/libraries/jcal/default.nix
> @@ -0,0 +1,44 @@
> [...]
> +stdenv.mkDerivation rec {
> +  name = "jcal";
> +  version = "v0.4.1";
> +
> +  src = fetchFromGitHub {
> +    owner = "fzerorubigd";
> +    repo = "jcal";
> +    rev = "e4678bebb7efb7faa4435be3e87fc64da53e942d";

In order to use the tagged release, use:

```suggestion
    rev = "v${version}";
```
