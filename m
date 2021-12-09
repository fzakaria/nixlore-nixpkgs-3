From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Override options of modules (documentation wanted)
Date: Thu, 09 Dec 2021 20:35:03 +0000
Message-ID: <16884.c990227259@nixpkgs.nixlore.dev>
In-Reply-To: <16884@nixpkgs.nixlore.dev>
References: <16884@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/16884#issuecomment-990227259
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yeah, `apply` is no good and I think it should be deprecated at some point because as @tomprince says it's not composable.

But yeah, `mkBefore` can be used to order definitions, so to answer the original question: This is how to prepend a string to a string option (notably `types.lines` which is the type of `preStart`, `types.str` doesn't work because it doesn't allow merging of definitions):

```nix
{ lib, ... }: {
  systemd.services.hydra-init.preStart = lib.mkBefore ''
    echo foo
  '';
}
```
