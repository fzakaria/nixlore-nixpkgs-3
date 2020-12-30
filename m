From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] amazon-init: run userdata as a script if it starts with #!
Date: Wed, 30 Dec 2020 23:50:01 +0000
Message-ID: <67345.rc550358582@nixpkgs.nixlore.dev>
In-Reply-To: <67345.rc550357869@nixpkgs.nixlore.dev>
References: <67345@nixpkgs.nixlore.dev> <67345.rc550357869@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/67345#discussion_r550358582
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

Now looking at the rest of the module, it kinda makes more sense. But I don't know if I like this "magic" behavior. I would much prefer a explicit approach (like having an option with an enum that you could pass a indicating if userData is a bash script, user expression, etc).
