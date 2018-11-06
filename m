From: "srhb" <srhb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gucci: init at 0.1.0
Date: Tue, 06 Nov 2018 10:35:10 +0000
Message-ID: <49813.rc231072545@nixpkgs.nixlore.dev>
In-Reply-To: <49813.patch.8dc6ed14a62d@nixpkgs.nixlore.dev>
References: <49813@nixpkgs.nixlore.dev> <49813.patch.8dc6ed14a62d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49813#discussion_r231072545
X-GitHub-Login: srhb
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

Is there a way we can enrich this to inject the version of the package into the build? Right now the finished binary returns a wrong version:

```
❯ result-bin/bin/gucci --version
gucci version 0.0.0-dev.0
```
