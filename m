From: "oxij" <oxij@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] Typed `nixpkgs.config` married to NixOS
Date: Thu, 14 Mar 2019 16:32:26 +0000
Message-ID: <57123.c472950968@nixpkgs.nixlore.dev>
In-Reply-To: <57123@nixpkgs.nixlore.dev>
References: <57123@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/57123#issuecomment-472950968
X-GitHub-Login: oxij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> But the actual implementation needs some more work because ATM the fixpoint over pkgs is made too late in `stage.nix` and `config.nix` is fed with the resulting `pkgs` which means that, e.g.
>
> ```
> { pkgs, ... }:
> {
>   config = {
>     packageOverrides = _: {
>       hello-test = pkgs.hello;
>     };
>   };
> }
> ```
>
> fails with infinite recursion error.

Ha-ha, turns out the problem was with `attrsOf`, not with the fixpointing of `pkgs`. I made a variant of `attrsOf` that is lazy in its attribute values and everything now works.

I.e. `packageOverrides` is now equivalent to an overlay for free. Example:

```
{ pkgs, ... }:
{
  config = {
    packageOverrides = super: {
      libcardiacarrest = super.libcardiacarrest.overrideAttrs (oldAttrs: { name = "ha-ha" + oldAttrs.name; });
      libpulseaudio = pkgs.libcardiacarrest;
      hello-test = pkgs.hello;
    };
  };
}
```

:]
