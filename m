From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fish: suppress expected warnings in fish init on NixOS
Date: Sat, 08 Jul 2017 18:59:34 +0000
Message-ID: <27236.rc126288056@nixpkgs.nixlore.dev>
In-Reply-To: <27236.rc126284305@nixpkgs.nixlore.dev>
References: <27236@nixpkgs.nixlore.dev> <27236.rc126284305@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/27236#discussion_r126288056
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/programs/fish.nix b/nixos/modules/programs/fish.nix
> @@ -107,9 +107,19 @@ in
> [...]
> +      # Here we prepare to filter out warnings about non-existent $PATH entries
> +      # because NixOS uses them intentionally.
> +      set -l warnings_filter_pattern '^set: Warning: \$PATH entry ".*" is not valid \(No such file or directory\)$'
> +
> +      # `fenv` should not attempt to modify $_, but it seems to do so when
> +      # used to run the bash `source` builtin. We don't need to hear about it,
> +      # either.
> +      set warnings_filter_pattern $warnings_filter_pattern"|"'|^set: Tried to change the read-only variable “_”$'

would it not be easier to just use:

```
fenv 'source ${config.system.build.setEnvironment}; unset _'
```

instead here?
