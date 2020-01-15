From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] Configuration file formats for JSON, INI, YAML and TOML
Date: Wed, 15 Jan 2020 14:29:34 +0000
Message-ID: <75584.rc366905104@nixpkgs.nixlore.dev>
In-Reply-To: <75584@nixpkgs.nixlore.dev>
References: <75584@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/75584#discussion_r366905104
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/settings-formats.nix b/lib/settings-formats.nix
> @@ -0,0 +1,138 @@
> [...]
> +    });
> +  */
> +
> +  json = rec {
> +
> +    empty = { _nixos_empty_json_value =
> +      throw ("You tried to access an option value of type json that is empty. "
> +        + "Use `lib.formats.json.get` on the value before using it.");

It might be a good idea to only have a single empty value for all
