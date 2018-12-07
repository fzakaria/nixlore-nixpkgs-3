From: "nlvw" <nlvw@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] bitwarden-cli: init at 1.6.0
Date: Fri, 07 Dec 2018 14:55:00 +0000
Message-ID: <51637.rc239833845@nixpkgs.nixlore.dev>
In-Reply-To: <51637.rc239762310@nixpkgs.nixlore.dev>
References: <51637@nixpkgs.nixlore.dev> <51637.rc239762310@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/51637#discussion_r239833845
X-GitHub-Login: nlvw
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/security/bitwarden-cli/default.nix b/pkgs/tools/security/bitwarden-cli/default.nix
> @@ -0,0 +1,38 @@
> [...]
> +  name = "bitwarden-cli-${version}";
> +  version = "v1.6.0";
> +
> +  src = fetchFromGitHub {
> +    owner = "bitwarden";
> +    repo = "cli";
> +    rev = "${version}";
> +    fetchSubmodules = true;

For this project you either have to fetchSubmodules or keep the dotGit files and npm has a command that will use git to fetch them.  The submodule is pointed at a specific tree/rev so it should be consistent.
