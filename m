From: "symphorien" <symphorien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/15] Write: init at 2.0.9 from Styluslabs
Date: Wed, 27 Jun 2018 19:39:37 +0000
Message-ID: <42574.rc198616546@nixpkgs.nixlore.dev>
In-Reply-To: <42574.patch.4d1818342147@nixpkgs.nixlore.dev>
References: <42574@nixpkgs.nixlore.dev> <42574.patch.4d1818342147@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42574#discussion_r198616546
X-GitHub-Login: symphorien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/graphics/write_stylus/default.nix b/pkgs/applications/graphics/write_stylus/default.nix
> @@ -0,0 +1,53 @@
> [...]
> +    comment = "a word processor for hadwriting";
> +    desktopName = "Write";
> +    genericName = "Write";
> +    categories = "Office;Graphics";
> +  };
> +
> +  src = fetchurl {
> +    url = "http://www.styluslabs.com/download/write-tgz";

Correct me if I am wrong, but the file pointed to by this url will probably change on the next update of Write, and will break the hash. If so, please replace it with an immutable url.
