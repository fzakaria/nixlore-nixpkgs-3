From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Add dunst service
Date: Tue, 26 Mar 2019 06:45:00 +0000
Message-ID: <58209.rc268959836@nixpkgs.nixlore.dev>
In-Reply-To: <58209.patch.96440760a5ec@nixpkgs.nixlore.dev>
References: <58209@nixpkgs.nixlore.dev> <58209.patch.96440760a5ec@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/58209#discussion_r268959836
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/x11/dunst.nix b/nixos/modules/services/x11/dunst.nix
> @@ -0,0 +1,160 @@
> [...]
> +    description = ''
> +      This gets appended verbatim to the command line of dunst.
> +    '';
> +  };
> +
> +  globalConfig = mkOption {
> +    type = types.nullOr (types.attrsOf types.string);
> +    default = null;

Why not
```
type = with types; attrsOf str;
default = { };
```
Anyway, use `types.str` because
```
# Deprecated; should not be used because it quietly concatenates
# strings, which is usually not what you want.
string = separatedString "";
```
