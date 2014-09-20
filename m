From: "roconnor" <roconnor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Fixes coq-8.3: requires OCaml 3.12 and lablgtk 2.14
Date: Sat, 20 Sep 2014 17:30:50 +0000
Message-ID: <4133.c56274435@nixpkgs.nixlore.dev>
In-Reply-To: <4133@nixpkgs.nixlore.dev>
References: <4133@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/4133#issuecomment-56274435
X-GitHub-Login: roconnor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Okay, I actually see now that there is a way of using mkOcamlPacakges that isn't so hard:

```
ocamlPackages_3_10_0 = (mkOcamlPackages ocaml_3_10_0 pkgs.ocamlPackages_3_10_0) // { lablgtk = pkgs.ocamlPackages_3_10_0.lablgtk_2_14 };
ocamlPackages_3_11_2 = (mkOcamlPackages ocaml_3_11_2 pkgs.ocamlPackages_3_11_2) // { lablgtk = pkgs.ocamlPackages_3_11_2.lablgtk_2_14 };
```

@vbgl Can you revert lablgtk to using only the lastest version and try my code above?

I still promise to clean up ocamlPackages using oop.nix but the my suggestion above should be good enough for now.
