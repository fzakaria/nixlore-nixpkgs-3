From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cbeams: init at 1.0.3
Date: Thu, 19 Mar 2020 18:51:32 +0000
Message-ID: <82007.rc395248305@nixpkgs.nixlore.dev>
In-Reply-To: <82007.patch.2e9cfaf3cf16@nixpkgs.nixlore.dev>
References: <82007@nixpkgs.nixlore.dev> <82007.patch.2e9cfaf3cf16@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/82007#discussion_r395248305
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/misc/cbeams/default.nix b/pkgs/misc/cbeams/default.nix
> @@ -0,0 +1,24 @@
> [...]
> +
> +  postPatch = ''
> +    sed -i "s/docopt==0.6.1/docopt>=0.6.1/; s/blessings==1.6/blessings>=1.6/" setup.py
> +  '';
> +
> +  meta = with lib; {
> +    homepage = "https://github.com/tartley/cbeams";
> +    description = "Command-line program to draw animated colored circles in the terminal";

is this just meant to be used as an application (not a python library)?
