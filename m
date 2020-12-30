From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] amazon-init: run userdata as a script if it starts with #!
Date: Wed, 30 Dec 2020 23:45:00 +0000
Message-ID: <67345.rc550357869@nixpkgs.nixlore.dev>
In-Reply-To: <67345.patch.9366c4c826ea@nixpkgs.nixlore.dev>
References: <67345@nixpkgs.nixlore.dev> <67345.patch.9366c4c826ea@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/67345#discussion_r550357869
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/virtualisation/amazon-init.nix b/nixos/modules/virtualisation/amazon-init.nix
> @@ -12,11 +12,26 @@ let
> [...]
> -      # copy it over. Also, look for a magic three-hash comment and set
> -      # that as the channel.
> -      if sed '/^\(#\|SSH_HOST_.*\)/d' < "$userData" | grep -q '\S'; then
> +      if isScript "$userData"; then
> +        # If the user-data is a script, run it.
> +        echo "user data is a script; running"
> +        chmod a+x "$userData"
> +        exec "$userData"

Any reason you can't do something like:

```
exec $SHELL "$userData"
```

Avoiding the `chmod` step.

BTW, is this `exec` intentional? It seems it will skip the rest of the script.
