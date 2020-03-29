From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] panopticon: init -> 0.16.0
Date: Sun, 29 Mar 2020 07:45:15 +0000
Message-ID: <37893.rc399760182@nixpkgs.nixlore.dev>
In-Reply-To: <37893.patch.6ab4d8ac87ca@nixpkgs.nixlore.dev>
References: <37893@nixpkgs.nixlore.dev> <37893.patch.6ab4d8ac87ca@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37893#discussion_r399760182
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/analysis/panopticon/default.nix b/pkgs/development/tools/analysis/panopticon/default.nix
> @@ -0,0 +1,52 @@
> [...]
> +    repo = pname;
> +    rev = "33ffec0d6d379d51b38d6ea00d040f54b1356ae4";
> +    sha256 = "1zv87nqhrzsxx0m891df4vagzssj3kblfv9yp7j96dw0vn9950qa";
> +  };
> +
> +  nativeBuildInputs = [ cmake ];
> +  buildInputs = [ makeWrapper ];
> +  propagatedBuildInputs = with qt5; [

Why are all those dependencies in `propagatedBuildInputs`. They should be in `buildInputs`.
