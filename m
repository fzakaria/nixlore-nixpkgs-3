From: "Profpatsch" <Profpatsch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/virtualbox-image: format bool params to on/off
Date: Fri, 27 Mar 2020 11:01:37 +0000
Message-ID: <80807.rc399185923@nixpkgs.nixlore.dev>
In-Reply-To: <80807.patch.7c1dd386eed5@nixpkgs.nixlore.dev>
References: <80807@nixpkgs.nixlore.dev> <80807.patch.7c1dd386eed5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/80807#discussion_r399185923
X-GitHub-Login: Profpatsch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/cli.nix b/lib/cli.nix
> @@ -1,6 +1,47 @@
> [...]
> +     Example:
> +       cli.mkDefaultOption "disk" "/dev/sda" => ["--disk" "/dev/sda"]
> +       cli.mkDefaultOption "ram" 2048 => ["--ram" "2048"]
> +  */
> +  mkDefaultOption =
> +    k: v: if v == null
> +      then []
> +      else [ (mkDefaultOptionName k) (lib.generators.mkValueStringDefault {} v) ];

you are referencing `mkDefaultOptionName` here directly from the let (definition below).

Instead, pass it as argument to the function.

```
mkDefaultOption = { mkOptionName ? mkDefaultOptionName }: k: v: 
```
