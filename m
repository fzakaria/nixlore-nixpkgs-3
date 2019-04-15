From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] automysqlinit: init at 3.0_rc6
Date: Mon, 15 Apr 2019 18:04:03 +0000
Message-ID: <59381.rc275480018@nixpkgs.nixlore.dev>
In-Reply-To: <59381.patch.5f4df8e50935@nixpkgs.nixlore.dev>
References: <59381@nixpkgs.nixlore.dev> <59381.patch.5f4df8e50935@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/59381#discussion_r275480018
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/backup/automysqlbackup.nix b/nixos/modules/services/backup/automysqlbackup.nix
> @@ -0,0 +1,110 @@
> [...]
> +  user = "automysqlbackup";
> +  group = "automysqlbackup";
> +
> +  toStr = val:
> +    if isList val then "( ${concatMapStringsSep " " (val: "'${val}'") val} )"
> +    else if isInt val then toString val
> +    else if true == val then "'yes'"
> +    else if false == val then "'no'"

I never would've thought to see a `if x == true then` where you couldn't just replace it with `if x then`!
