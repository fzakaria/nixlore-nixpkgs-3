From: "tomberek" <tomberek@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] amazon-init: run userdata as a script if it starts with #!
Date: Sun, 28 Feb 2021 01:24:04 +0000
Message-ID: <67345.rc584214478@nixpkgs.nixlore.dev>
In-Reply-To: <67345.patch.9366c4c826ea@nixpkgs.nixlore.dev>
References: <67345@nixpkgs.nixlore.dev> <67345.patch.9366c4c826ea@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/67345#discussion_r584214478
X-GitHub-Login: tomberek
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/virtualisation/amazon-init.nix b/nixos/modules/virtualisation/amazon-init.nix
> @@ -12,11 +12,26 @@ let
> [...]
> +    isScript() {
> +        local fn="$1"
> +        local fd
> +        local magic
> +        exec {fd}< "$fn"
> +        read -r -n 2 -u "$fd" magic
> +        exec {fd}<&-
> +        if [[ "$magic" =~ \#! ]]; then return 0; else return 1; fi

Doing some iterating/golfing:

Test already returns 0/1.
```
        return [[ "$magic" =~ \#! ]]
```

Function returns result of last command.
```
        [[ "$magic" =~ \#! ]]
```

We're only testing for exact match, no need for regex. We're only reading 2 chars into the var.
```
        [[ "$magic" == \#! ]]
```

POSIX
```suggestion
        [ "$magic" = \#! ]
```
