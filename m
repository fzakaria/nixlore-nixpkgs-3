From: "eqyiel" <eqyiel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] awsebcli: clean up derivation
Date: Sun, 25 Feb 2018 23:54:02 +0000
Message-ID: <35380.rc170473875@nixpkgs.nixlore.dev>
In-Reply-To: <35380.rc170180773@nixpkgs.nixlore.dev>
References: <35380@nixpkgs.nixlore.dev> <35380.rc170180773@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35380#discussion_r170473875
X-GitHub-Login: eqyiel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/virtualization/awsebcli/default.nix b/pkgs/tools/virtualization/awsebcli/default.nix
> @@ -2,70 +2,52 @@
> [...]
>        });
>  
> -      docker = super.docker.overridePythonAttrs (oldAttrs: rec {
> +      docker = super.docker.overridePythonAttrs (oldAttrs: {
> +        src = super.fetchPypi {
>            pname = "docker-py";
>            version = "1.7.2";
> -          name = "${pname}-${version}";

You're right that `docker-py` is no longer required.  `docker` is now an optional dependency.  Even though it's an optional dependency the script is a bit evil, it will try and install `docker` using `pip` if you run a command that requires it.  I'm not sure how to resolve this though, because the `docker` in `nixpkgs` requires a version of `requests` that `awsebcli` is not satisified with.  I'll remove it for now.
