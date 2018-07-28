From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cli53: 0.4.4 -> 0.8.12
Date: Sat, 28 Jul 2018 22:21:56 +0000
Message-ID: <44130.rc205955434@nixpkgs.nixlore.dev>
In-Reply-To: <44130.patch.27d4088eb489@nixpkgs.nixlore.dev>
References: <44130@nixpkgs.nixlore.dev> <44130.patch.27d4088eb489@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44130#discussion_r205955434
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/admin/cli53/default.nix b/pkgs/tools/admin/cli53/default.nix
> @@ -1,30 +1,19 @@
> [...]
> -  '';
> -
> -  # Tests do not function
> -  doCheck = false;
> +  src = fetchgit {
> +    rev = "2624c7c4b38a33cdbd166dad1d3e512830f453e4";
> +    url = "https://github.com/barnybug/cli53.git";
> +    sha256 = "0bhczmzrgf7ypnhhzdrgnvg8cw8ch1x1d0cgajc5kklq9ixv9ygi";

Since there seems to be no git submodules in this project, `fetchFromGitHub` is the preferred method.
