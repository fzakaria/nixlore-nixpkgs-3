From: "tomfitzhenry" <tomfitzhenry@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ronn: update gems (mustache 1.1.1 -> 1.1.3)
Date: Thu, 31 Dec 2026 01:51:03 +0000
Message-ID: <602826.rc5105124506@nixpkgs.nixlore.dev>
In-Reply-To: <602826.patch.53fa0affad39@nixpkgs.nixlore.dev>
References: <602826@nixpkgs.nixlore.dev> <602826.patch.53fa0affad39@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/602826#discussion_r5105124506
X-GitHub-Login: tomfitzhenry
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261231015103.hiz7czVKQaqSv0gv4qofXxlHVcEpNCcCGe8CnU-eUJo@z>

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

I see https://github.com/apjanke/ronn-ng/pull/138 has raised this fix upstream.

Could be worth trying to get that merged (e.g. noting it's been tested, and is desired), which saves nixpkgs having to carry this patch now, and then un-carry it later. Helps other distros too!
