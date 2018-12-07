From: "srhb" <srhb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] bitwarden-cli: init at 1.6.0
Date: Fri, 07 Dec 2018 10:35:02 +0000
Message-ID: <51637.rc239762310@nixpkgs.nixlore.dev>
In-Reply-To: <51637.patch.c710cc398bc5@nixpkgs.nixlore.dev>
References: <51637@nixpkgs.nixlore.dev> <51637.patch.c710cc398bc5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/51637#discussion_r239762310
X-GitHub-Login: srhb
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

Can you double check that `fetchSubmodules` is necessary? Many projects bundle all of the release artifacts properly in their release tarballs, which is always preferable for us, since we can then just grab the flat tarball instead of the git tree.
