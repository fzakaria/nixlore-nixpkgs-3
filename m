From: "vaibhavsagar" <vaibhavsagar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Can't override haskellPackages.binary
Date: Sun, 15 Oct 2017 11:57:52 +0000
Message-ID: <30355.c336706734@nixpkgs.nixlore.dev>
In-Reply-To: <30355@nixpkgs.nixlore.dev>
References: <30355@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/30355#issuecomment-336706734
X-GitHub-Login: vaibhavsagar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

FWIW I need this because I'm trying to build Idris, which overrides `binary` in [`stack.yaml`](https://github.com/idris-lang/Idris-dev/blob/d6be6210f0e376b8824bff45ef2ee0fa93f02bfa/stack.yaml#L16). Let me try that second version and see if it gets me anywhere :smile:

Edit: no luck with
```nix
with import <nixpkgs> {}; (haskellPackages.override {
  overrides = self: super: {
    binary = super.callHackage "binary" "0.8.5.1" {};
  };
}).binary
```
