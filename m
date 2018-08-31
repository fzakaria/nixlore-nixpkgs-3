From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] pythonPackages.distributed: 1.15.1 -> 1.22.1
Date: Fri, 31 Aug 2018 11:07:50 +0000
Message-ID: <44657.rc214319636@nixpkgs.nixlore.dev>
In-Reply-To: <44657.patch.5704642a3f8d@nixpkgs.nixlore.dev>
References: <44657@nixpkgs.nixlore.dev> <44657.patch.5704642a3f8d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44657#discussion_r214319636
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pytest-faulthandler/default.nix b/pkgs/development/python-modules/pytest-faulthandler/default.nix
> @@ -0,0 +1,34 @@
> [...]
> +  propagatedBuildInputs = [ pytest ] ++ lib.optional (pythonOlder "3.0") faulthandler;
> +
> +  checkPhase = ''
> +    py.test
> +  '';
> +
> +  meta = {
> +    description = "py.test plugin that activates the fault handler module for tests";

Capitalize.
