From: "Malix-Labs" <Malix-Labs@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] lib.options: add `optionToDoc`
Date: Sat, 02 Jan 2027 00:19:39 +0000
Message-ID: <553364.rc5119698164@nixpkgs.nixlore.dev>
In-Reply-To: <553364.rc4585245298@nixpkgs.nixlore.dev>
References: <553364@nixpkgs.nixlore.dev> <553364.rc4585245298@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/553364#discussion_r5119698164
X-GitHub-Login: Malix-Labs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20270102001939.iZsl2LHfB8KITXkXiB0FG1J7ogL3FdkM0a7F5JdH7d4@z>

> diff --git a/lib/options.nix b/lib/options.nix
> @@ -564,66 +575,480 @@ rec {
> [...]
> +      name = showOption opt.loc;
> +      visible = opt.visible or true;
> +    in
> +    {
> +      description = opt.description or null;
> +      declarations = filter (x: x != unknownModule) opt.declarations;
> +      internal = opt.internal or false;
> +      visible = if isBool visible then visible else visible == "shallow";

my bad on wording, `foldOptionSet` only skips traversing a hidden option's sub-options (`subVisible`), not the option itself. so `visible = false` still emits the option with `x-visible = false` (and `"transparent"` emits `x-visible = false` while still traversing sub-options)

documented this in ae62d81c218e2c5aa4515e3af6bfdca86abac90f and keeping any filter flag as a follow-up
