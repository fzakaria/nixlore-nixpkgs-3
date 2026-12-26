From: "SFrijters" <SFrijters@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] buildGoModule: enable structuredAttrs by default
Date: Sat, 26 Dec 2026 20:34:30 +0000
Message-ID: <580477.rc5062673187@nixpkgs.nixlore.dev>
In-Reply-To: <580477.patch.ca643f5737eb@nixpkgs.nixlore.dev>
References: <580477@nixpkgs.nixlore.dev> <580477.patch.ca643f5737eb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/580477#discussion_r5062673187
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261226203430.-z3jwYYtQI7bztZZUoibwvERKBNZBBHvXbQqDCKP0IU@z>

> diff --git a/pkgs/build-support/go/module.nix b/pkgs/build-support/go/module.nix
> @@ -331,6 +333,7 @@ lib.extendMkDerivation {
>          '';
>  
>        strictDeps = true;
> +      inherit __structuredAttrs;

Maybe use the snippet from Python and other recently migrated builders:
```
__structuredAttrs =
  if args.__structuredAttrs or false then
    warn "Explicitly setting `__structuredAttrs = true;` for Go package <relevant name variable in this builder> is redundant" __structuredAttrs
  else
    __structuredAttrs;
```
I expect there will be some cargo culting going on for a while if we don't block it in nixpkgs.

Also, I just did a quick grep and there are maybe two dozen or so packages that explicitly set `strictDeps` on `buildGoModule`, maybe we can also use
```
strictDeps =
  if args ? strictDeps then
    lib.warn "Explicitly setting `strictDeps` for <relevant name variable in this builder> via buildGoModule has no effect" true
  else
    true;
```
which I also proposed for https://github.com/NixOS/nixpkgs/pull/605566 that also has `strictDeps` enabled without a formal way to switch it off.

That will cause eval failures for all offending packages but cleaning it up seems easy enough after all the other stuff you migrated :)
