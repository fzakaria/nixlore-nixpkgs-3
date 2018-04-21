From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sympow: init at 1.018.1
Date: Sat, 21 Apr 2018 07:09:31 +0000
Message-ID: <38804.rc183202459@nixpkgs.nixlore.dev>
In-Reply-To: <38804.rc182095530@nixpkgs.nixlore.dev>
References: <38804@nixpkgs.nixlore.dev> <38804.rc182095530@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38804#discussion_r183202459
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/science/math/sympow/default.nix b/pkgs/development/libraries/science/math/sympow/default.nix
> @@ -0,0 +1,82 @@
> [...]
> +  };
> +
> +  nativeBuildInputs = [
> +    makeWrapper
> +  ];
> +
> +  configurePhase = ''
> +    ./Configure # doesn't take any options

I'm not sure.  It's probably just because of history; I suspect it comes from beginnings of nixpkgs.  In time it turned out you usually only want to override the inside and not pre/post, and now it's much more difficult to change such basic things.
