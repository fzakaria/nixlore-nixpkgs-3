From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] stups: init at 1.1.21
Date: Sat, 19 Oct 2019 15:39:49 +0000
Message-ID: <71389.rc336742078@nixpkgs.nixlore.dev>
In-Reply-To: <71389.patch.7c081dde0686@nixpkgs.nixlore.dev>
References: <71389@nixpkgs.nixlore.dev> <71389.patch.7c081dde0686@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/71389#discussion_r336742078
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/stups-tokens/default.nix b/pkgs/development/python-modules/stups-tokens/default.nix
> @@ -0,0 +1,25 @@
> [...]
> +buildPythonPackage rec {
> +  pname = "stups-tokens";
> +  version = "1.1.19";
> +  doCheck = false;
> +  propagatedBuildInputs = [
> +    requests
> +  ];
> +  src = fetchPypi {

generally I like to see src come before any build inputs... as it aligns more closely to the order in which the expression gets evaluated. Also build inputs can be quite long in some cases
