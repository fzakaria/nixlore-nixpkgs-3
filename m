From: "8573" <8573@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] git-series: init at 0.9.1
Date: Fri, 19 May 2017 19:15:59 +0000
Message-ID: <25666.rc117556127@nixpkgs.nixlore.dev>
In-Reply-To: <25666.patch.3b69497bb178@nixpkgs.nixlore.dev>
References: <25666@nixpkgs.nixlore.dev> <25666.patch.3b69497bb178@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/25666#discussion_r117556127
X-GitHub-Login: 8573
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/git-series/default.nix b/pkgs/development/tools/git-series/default.nix
> @@ -0,0 +1,33 @@
> [...]
> +buildRustPackage rec {
> +  version = "0.9.1";
> +  name = "git-series-${version}";
> +
> +  src = fetchFromGitHub {
> +    owner = "git-series";
> +    repo = "git-series";
> +    rev = "b5fd4aff43137a777f67771be29e7f9020c0d187";

I think it's normal, and better, to use the `version` attribute here: `rev = version;`. That way, only the `version` attribute (and the hashes, of course, and maybe the dependencies) need be updated to  update the package.
