From: "appsforartists" <appsforartists@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ronn: update gems (mustache 1.1.1 -> 1.1.3)
Date: Thu, 31 Dec 2026 02:20:22 +0000
Message-ID: <602826.rc5105313501@nixpkgs.nixlore.dev>
In-Reply-To: <602826.rc5105124506@nixpkgs.nixlore.dev>
References: <602826@nixpkgs.nixlore.dev> <602826.rc5105124506@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/602826#discussion_r5105313501
X-GitHub-Login: appsforartists
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ro/ronn/package.nix b/pkgs/by-name/ro/ronn/package.nix
> @@ -11,6 +12,16 @@ let
> [...]
> +        # mustache >= 1.1.3 returns an Array from Mustache.template_path
> +        dontBuild = false;
> +        postPatch = ''
> +          substituteInPlace lib/ronn/template.rb \
> +            --replace-fail "[Template.template_path]" "Array(Template.template_path)"
> +        '';
> +      };
> +    };

Good find.  Commented on that issue.

In the interim, I wonder if we can reference that commit by SHA.  Would that be sufficient to get this merged?
