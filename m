From: "7c6f434c" <7c6f434c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] demo of nixpkgs-fmt 35ae8e6498e23d1b05091976acc0ae2a6f749096
Date: Thu, 19 Mar 2020 10:39:46 +0000
Message-ID: <82932.rc394932906@nixpkgs.nixlore.dev>
In-Reply-To: <82932.rc394925049@nixpkgs.nixlore.dev>
References: <82932@nixpkgs.nixlore.dev> <82932.rc394925049@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/82932#discussion_r394932906
X-GitHub-Login: 7c6f434c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/cli.nix b/lib/cli.nix
> @@ -42,42 +42,42 @@ rec {
> [...]
> +    {
> +      # how to string-format the option name;
> +      # by default one character is a short option (`-`),
> +      # more than one characters a long option (`--`).
> +      mkOptionName ? k:
> +      if builtins.stringLength k == 1
> +      then "-${k}"
> +      else "--${k}"

You meant relative to `k:`, right?
