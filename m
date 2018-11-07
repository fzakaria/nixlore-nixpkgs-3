From: "braydenjw" <braydenjw@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gucci: init at 0.1.0
Date: Wed, 07 Nov 2018 00:37:37 +0000
Message-ID: <49813.rc231346245@nixpkgs.nixlore.dev>
In-Reply-To: <49813.rc231072545@nixpkgs.nixlore.dev>
References: <49813@nixpkgs.nixlore.dev> <49813.rc231072545@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49813#discussion_r231346245
X-GitHub-Login: braydenjw
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/text/gucci/default.nix b/pkgs/tools/text/gucci/default.nix
> @@ -0,0 +1,28 @@
> [...]
> +    repo = "gucci";
> +    rev = version;
> +    sha256 = "0ksrmzb3iggc7gm51fl0jbb15d0gmpclslpkq2sl2xjzk29pkllq";
> +  };
> +
> +  goDeps = ./deps.nix;
> +
> +  buildFlags = "--tags release";

> Actiually, what does --tags release even do? I don't see it in the upstream travis spec.

That was a left-over from the Go package instructions in the Nix manual. You're correct that it accomplishes nothing here. Removed!

> I think this will work for injecting the version

Added!
