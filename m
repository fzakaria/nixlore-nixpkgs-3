From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] pipreqs: init at 0.4.9 | pythonPackage.yarg: init at 0.1.9
Date: Fri, 28 Dec 2018 10:18:02 +0000
Message-ID: <52647.rc244295680@nixpkgs.nixlore.dev>
In-Reply-To: <52647.rc244172833@nixpkgs.nixlore.dev>
References: <52647@nixpkgs.nixlore.dev> <52647.rc244172833@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/52647#discussion_r244295680
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/yarg/default.nix b/pkgs/development/python-modules/yarg/default.nix
> @@ -0,0 +1,23 @@
> [...]
> +
> +  propagatedBuildInputs = [ requests ];
> +
> +  # tests requires tox / requires sysctl commands
> +  doCheck = false;
> +
> +  meta = with lib; {
> +    description = "A semi hard Cornish cheese, also queries PyPI";

I know it is but in this case, I'd prefer not to follow upstream. You can take Fedora as inspiration: https://repology.org/metapackage/python:yarg/packages.
