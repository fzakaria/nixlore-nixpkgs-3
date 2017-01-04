From: "zimbatm" <zimbatm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] bitbucket-server-cli: init at 0.7.0
Date: Wed, 04 Jan 2017 09:53:22 +0000
Message-ID: <21616.rc94555034@nixpkgs.nixlore.dev>
In-Reply-To: <21616.rc94504396@nixpkgs.nixlore.dev>
References: <21616@nixpkgs.nixlore.dev> <21616.rc94504396@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/21616#discussion_r94555034
X-GitHub-Login: zimbatm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/version-management/git-and-tools/bitbucket-server-cli/default.nix b/pkgs/applications/version-management/git-and-tools/bitbucket-server-cli/default.nix
> @@ -0,0 +1,19 @@
> +{ lib, bundlerEnv, ruby }:
> +
> +bundlerEnv rec {
> +  name = "bitbucket-server-cli-${version}";
> +
> +  version = (import gemset).atlassian-stash.version;

If the package name was the same as the gem name, setting `pname = "atlassian-stash";` would have the same result.
