From: "danbst" <danbst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] [RFC] add ability to merge structured configs
Date: Sun, 10 Feb 2019 07:42:40 +0000
Message-ID: <42838.rc255326389@nixpkgs.nixlore.dev>
In-Reply-To: <42838.rc255325802@nixpkgs.nixlore.dev>
References: <42838@nixpkgs.nixlore.dev> <42838.rc255325802@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42838#discussion_r255326389
X-GitHub-Login: danbst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/system/boot/kernel_config.nix b/nixos/modules/system/boot/kernel_config.nix
> @@ -0,0 +1,137 @@
> [...]
> +        to an intermediate string that can be parsed by generate-config.pl to
> +        answer the kernel `make defconfig`.
> +      '';
> +    };
> +
> +    settings = mkOption {
> +      type = types.attrsOf kernelItem;
> +      example = literalExample '' with lib.kernel; {

Ah, maybe make it back?
```
{ lib, version ? null }:

with lib;
rec {
  # Common patterns/legacy
  whenAtLeast = ver: mkIf (versionAtLeast version ver);
  whenOlder   = ver: mkIf (versionOlder version ver);
  # range is (inclusive, exclusive)
  whenBetween = verLow: verHigh: mkIf (versionAtLeast version verLow && versionOlder version verHigh);
 ...
}
```
Then resolve "null" version as "current version" in merger. Even without `whenBetween`, `whenOlder` and `whenAtLeast` this `lib.kernel` is useful (see https://github.com/NixOS/nixpkgs/issues/55415)
