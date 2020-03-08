From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cbeams: init at 1.0.3
Date: Sun, 08 Mar 2020 18:00:24 +0000
Message-ID: <82007.rc389391705@nixpkgs.nixlore.dev>
In-Reply-To: <82007.patch.2e9cfaf3cf16@nixpkgs.nixlore.dev>
References: <82007@nixpkgs.nixlore.dev> <82007.patch.2e9cfaf3cf16@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/82007#discussion_r389391705
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/misc/cbeams/default.nix b/pkgs/misc/cbeams/default.nix
> @@ -0,0 +1,24 @@
> [...]
> +
> +  postPatch = ''
> +    sed -i "s/docopt==0.6.1/docopt/; s/blessings==1.6/blessings/" setup.py
> +  '';
> +
> +  meta = with lib; {
> +    homepage = "https://github.com/tartley/cbeams";
> +    description = "I've seen things you people wouldn't believe.";

Descriptions should be descriptive. Even people familiar with the quote won't be able to tell what this is about. Check [Repology](https://repology.org/project/python:cbeams/information) for example.
