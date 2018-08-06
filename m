From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] solaar: add unreleased but supported master branch version
Date: Mon, 06 Aug 2018 21:39:52 +0000
Message-ID: <43991.rc208037885@nixpkgs.nixlore.dev>
In-Reply-To: <43991.patch.f2e2bbd05a42@nixpkgs.nixlore.dev>
References: <43991@nixpkgs.nixlore.dev> <43991.patch.f2e2bbd05a42@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43991#discussion_r208037885
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/solaar-unstable/default.nix b/pkgs/applications/misc/solaar-unstable/default.nix
> @@ -0,0 +1,42 @@
> [...]
> +python34Packages.buildPythonApplication rec {
> +  name = "solaar-unstable-${version}";
> +  version = "2018-02-02";
> +  namePrefix = "";
> +  src = fetchFromGitHub {
> +    owner = "pwr";
> +    repo = "Solaar";
> +    rev = "master";

This should be a tag or commit that will not change. This hash will change each time with master.
