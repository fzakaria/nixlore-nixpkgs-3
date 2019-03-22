From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] la-capitaine-icon-theme: init at 0.6.1
Date: Fri, 22 Mar 2019 17:10:48 +0000
Message-ID: <58064.rc268261956@nixpkgs.nixlore.dev>
In-Reply-To: <58064.rc267888740@nixpkgs.nixlore.dev>
References: <58064@nixpkgs.nixlore.dev> <58064.rc267888740@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/58064#discussion_r268261956
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/data/icons/la-capitaine-icon-theme/default.nix b/pkgs/data/icons/la-capitaine-icon-theme/default.nix
> @@ -0,0 +1,30 @@
> [...]
> +    owner = "keeferrourke";
> +    repo = "la-capitaine-icon-theme";
> +    rev = "v${version}";
> +    sha256 = "0cm2scrcg5h45y56h822ywyvfzns1x4wf3gqq96cwb22dc7ny1g9";
> +  };
> +
> +  postPatch = ''
> +    rm configure

Looks like it would install a subdirectory `La-Capitaine` to the correct location but the organization in tree wouldn't work for that. There's also functionality within the configure script (variants) which is missing.

However you can use a custom install phase for this package  for now, and then pr them with your change. Hope I didn't give the impression that was necessary.
