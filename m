From: "roconnor" <roconnor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Fixes coq-8.3: requires OCaml 3.12 and lablgtk 2.14
Date: Sat, 20 Sep 2014 17:19:47 +0000
Message-ID: <4133.c56274123@nixpkgs.nixlore.dev>
In-Reply-To: <4133@nixpkgs.nixlore.dev>
References: <4133@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/4133#issuecomment-56274123
X-GitHub-Login: roconnor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@peti This would be a lot easier if I merge https://github.com/NixOS/nixpkgs/blob/c7ff9cb8ebf038b7a910a7b562e42b8359856e2e/lib/oop.nix into master.

Then we could write

```
ocamlPackages_3_11_2 = newExtend (mkOcamlPackages ocaml_3_11_2) (self: { lablgtk = self.lablgtk_2_14 } )
```

I propose we let vbgl's commit go as is and I promise to clean up the ocamlPackages using oop.nix.  Unless, peti, you see a clever way of using mkOcamlPacakges as is without this patch turning into a major refactoring.
