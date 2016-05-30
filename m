From: "vbgl" <vbgl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] Update the Eliom ecosystem to 2016-01
Date: Mon, 30 May 2016 16:57:18 +0000
Message-ID: <15833.c222527828@nixpkgs.nixlore.dev>
In-Reply-To: <15833@nixpkgs.nixlore.dev>
References: <15833@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/15833#issuecomment-222527828
X-GitHub-Login: vbgl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I believe that the claim in your last commit does not hold: eliom can work without PPX and with OCaml-4.01. That being said, I am not convinced that maintaining two eliom configurations (with and without PPX) is worth the trouble; so enabling eliom only on 4.02 may be the right choice.

Edit: after looking a little bit further, it seems easy to build eliom without PPX support. Here is the pre-configure hook that I tested in the eliom derivation. It builds fine (with ocaml-4.01); I did not test that eliom works well.

```
preConfigure = stdenv.lib.optionalString (!stdenv.lib.versionAtLeast ocamlVersion "4.02") ''
      export PPX=false
    '';
```
