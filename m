From: "nbp" <nbp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Override options of modules (documentation wanted)
Date: Wed, 10 Aug 2016 09:30:42 +0000
Message-ID: <16884.c238814281@nixpkgs.nixlore.dev>
In-Reply-To: <16884@nixpkgs.nixlore.dev>
References: <16884@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/16884#issuecomment-238814281
X-GitHub-Login: nbp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@butterflya sorry for the late reply.

I will reply with 2 answers:

1/ Using an option _definition_ to rewrite other option definitions would add a lot of complexity to the evaluation process, as we would need to order option definitions, to let some code provided in an option definition pre-process the options.

Apart from the technical aspect, for simplicity reasons, I am against having function in option definitions.  The main reason being that functions are harder to understand (even if developers are used to this notion), harder to document, and harder to reason about.

2/ The module system allow one to extend option _declarations_, and option declarations already have a system for post-processing all option definitions.

``` nix
{lib, ...}:

{ config = {
    systemd.services.hydra-init = {...}: {
      options = {
         preStart = lib.mkOption {
           apply = str: myFun str;
         };
      };
      config = {};
    };
  };
}
```

This _apply_ function is used for post-processing the result of the merge of all valid option definitions.  The result of the apply function is what is made visible by `config.systemd.services.hydra-init.preStart`.

Thus, by extending the option definition `systemd.services.hydra-init` with a module, you can locally (only `hydra-init`) extend the `preStart` option with an apply post-processing function.
