From: "oxij" <oxij@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] WIP: nixos: mkEnableOption on steroids for discoverable `man configuration.nix`
Date: Thu, 21 Apr 2016 10:01:17 +0000
Message-ID: <14860.c212840568@nixpkgs.nixlore.dev>
In-Reply-To: <14860@nixpkgs.nixlore.dev>
References: <14860@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/14860#issuecomment-212840568
X-GitHub-Login: oxij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> This PR doesn't really describe what it does. What does the generated manpage look like?

It (mostly) does #9306, but I guess it's easier to show, than to explain. Added a screenshot to the top.

> :-1: on function names like `mkWheneverToPkgOption`, I have no idea what that does. In general, I don't like adding more abstraction/obfuscation to the NixOS module system - when I see `mkOption` I know what it does; functions like `mkEnableOption'` just make it harder to understand a module.

Yep, names are subject to change. `mkWheneverToPkgOption` would probably
be gone too. This is just an experiment for me and a preview for you
that should hopefully show me whether there's a chance to merge this
upstream (or should I just relax and implement it on top of my own
branch full of awesome rejected things).

NixOS already has `mkEnableOption`, I just implemented a better one
(currently by copy-paste, but I plan to drop/deprecate current
`mkEnableOption` after I refactor everything). Currently
`mkEnableOption` is actually enforced in new PRs.

So, you can safely assume that the current set of patches won't add any
new `mkOption`-like functions (or one, in case of `mkEnableOption`
deprecation).

Moreover, I actually plan to add another `mkOption` variant for
`whatever.package'-like options. E.g. consider`fonts.fonts` option for
a moment. Wouldn't it be awesome to list most of (or even all) the
available fonts in the man page? My current implementation (out of this
branch yet) does this by:

```
font.fonts = mkPackageListOption {
  name = "List of primary font paths.";
  default = literalPackages pkgs [ "pkgs.some" "pkgs.font" ];
  example = literalPackages pkgs [ "pkgs.dejavu_fonts" ];
  packages = literalPackages pkgs [ "all" "other" "fonts" ];
};
```

which reduces to

```
font.fonts = mkOption {
  name = "List of primary font paths.";
  default = [ pkgs.some pkgs.font ];
  defaultText = ''[ "pkgs.some" "pkgs.font" ]'';
  example = literalExample ''[ "pkgs.dejavu_fonts" ]'';
  packages = literalPackages pkgs [ "pkgs.some" "pkgs.font" "pkgs.dejavu_fonts" "all" "other" "fonts" ];
};
```

Moreover, if one to group all the fonts in `top-level/all-packages.nix`
into a common attrset ''"all" "other" "fonts"'' part could become
completely automatic.

Can we agree that this is cool? (I would then also try to drop
`defaultText' thing altogether, at least from the nixos modules, because
it's only ever used in this type of use case.)

Ask away if something is still unclear.
