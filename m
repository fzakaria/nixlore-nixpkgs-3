From: "drewrisinger" <drewrisinger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] scikit-survival: init at 0.11
Date: Mon, 23 Mar 2020 17:28:25 +0000
Message-ID: <82410.rc396627121@nixpkgs.nixlore.dev>
In-Reply-To: <82410.r379657541@nixpkgs.nixlore.dev>
References: <82410@nixpkgs.nixlore.dev> <82410.r379657541@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/82410#discussion_r396627121
X-GitHub-Login: drewrisinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/osqp/default.nix b/pkgs/development/python-modules/osqp/default.nix
> @@ -12,11 +12,14 @@
> [...]
> -  version = "0.6.1";
> +  version = "unstable-2020-03-18";
>  
> -  src = fetchPypi {
> -    inherit pname version;
> -    sha256 = "130frig5bznfacqp9jwbshmbqd2xw3ixdspsbkrwsvkdaab7kca7";
> +  src = fetchgit {
> +    url = "https://github.com/GuillaumeDesforges/osqp-python";

Use fetchFromGitHub.
Also include a note of what to revert when OSQP PR XX is closed
