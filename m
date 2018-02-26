From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] awsebcli: clean up derivation
Date: Mon, 26 Feb 2018 07:20:30 +0000
Message-ID: <35380.rc170509385@nixpkgs.nixlore.dev>
In-Reply-To: <35380.rc170180773@nixpkgs.nixlore.dev>
References: <35380@nixpkgs.nixlore.dev> <35380.rc170180773@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35380#discussion_r170509385
X-GitHub-Login: dotlambda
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

Okay, then we should try to add it nevertheless. Is there maybe a patch to make `awsebcli` work with a newer version of `requests`?
