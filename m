From: "zimbatm" <zimbatm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] git-fame: init at 2.5.2
Date: Mon, 10 Jul 2017 08:26:48 +0000
Message-ID: <27145.rc126360701@nixpkgs.nixlore.dev>
In-Reply-To: <27145.patch.35cb078d7857@nixpkgs.nixlore.dev>
References: <27145@nixpkgs.nixlore.dev> <27145.patch.35cb078d7857@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/27145#discussion_r126360701
X-GitHub-Login: zimbatm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/version-management/git-and-tools/git-fame/default.nix b/pkgs/applications/version-management/git-and-tools/git-fame/default.nix
> @@ -0,0 +1,19 @@
> [...]
> +bundlerEnv rec {
> +  name = "git-fame-${version}";
> +
> +  version = "2017-01-14";
> +  inherit ruby;
> +  gemdir = ./.;
> +
> +  pname = "git_fame";

it's possible that setting both the name and pname doesn't interact very well. If the ruby gem is called "git_fame" then it's better to name the package the same way.
