From: "zimbatm" <zimbatm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] bitbucket-server-cli: init at 0.7.0
Date: Wed, 04 Jan 2017 09:52:43 +0000
Message-ID: <21616.rc94554924@nixpkgs.nixlore.dev>
In-Reply-To: <21616.patch.e208b3bcf258@nixpkgs.nixlore.dev>
References: <21616@nixpkgs.nixlore.dev> <21616.patch.e208b3bcf258@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/21616#discussion_r94554924
X-GitHub-Login: zimbatm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/version-management/git-and-tools/bitbucket-server-cli/default.nix b/pkgs/applications/version-management/git-and-tools/bitbucket-server-cli/default.nix
> @@ -0,0 +1,19 @@
> [...]
> +bundlerEnv rec {
> +  name = "bitbucket-server-cli-${version}";
> +
> +  version = (import gemset).atlassian-stash.version;
> +  inherit ruby;
> +  gemfile = ./Gemfile;
> +  lockfile = ./Gemfile.lock;
> +  gemset = ./gemset.nix;

Just FYI, it's possible to replace these 3 lines with `gemdir = ./.;`
